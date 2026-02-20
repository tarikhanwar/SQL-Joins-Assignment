## Step 1: Create Database
create DATABASE company_joins;
use company_joins;

## Step 2: Create Tables
## 🔹 Table 1: Customers
CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    CustomerName VARCHAR(50),
    City VARCHAR(50));

## Insert Data
INSERT INTO Customers VALUES
(1, 'John Smith', 'New York'),
(2, 'Mary Johnson', 'Chicago'),
(3, 'Peter Adams', 'Los Angeles'),
(4, 'Nancy Miller', 'Houston'),
(5, 'Robert White', 'Miami');

## 🔹 Table 2: Orders
CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustomerID INT,
    OrderDate DATE,
    Amount INT);
    
## Insert Data
INSERT INTO Orders VALUES
(101, 1, '2024-10-01', 250),
(102, 2, '2024-10-05', 300),
(103, 1, '2024-10-07', 150),
(104, 3, '2024-10-10', 450),
(105, 6, '2024-10-12', 400);

## 🔹 Table 3: Payments
CREATE TABLE Payments (
    PaymentID VARCHAR(10) PRIMARY KEY,
    CustomerID INT,
    PaymentDate DATE,
    Amount INT);

## Insert Data
INSERT INTO Payments VALUES
('P001', 1, '2024-10-02', 250),
('P002', 2, '2024-10-06', 300),
('P003', 3, '2024-10-11', 450),
('P004', 4, '2024-10-15', 200);

## 🔹 Table 4: Employees (For Self Join Practice)
CREATE TABLE Employees (
    EmployeeID INT PRIMARY KEY,
    EmployeeName VARCHAR(50),
    ManagerID INT);
    
##  Insert Data
INSERT INTO Employees VALUES
(1, 'Alex Green', NULL),
(2, 'Brian Lee', 1),
(3, 'Carol Ray', 1),
(4, 'David Kim', 2),
(5, 'Eva Smith', 2);

## Question 1: Customers who placed at least one order
SELECT DISTINCT C.*
FROM Customers C
INNER JOIN Orders O
ON C.CustomerID = O.CustomerID;

## Question 2: All customers and their orders (including no orders)
SELECT C.*, O.OrderID, O.Amount
FROM Customers C
LEFT JOIN Orders O
ON C.CustomerID = O.CustomerID;

## Question 3: All orders and their customers (including unknown customers)
SELECT O.*, C.CustomerName
FROM Orders O
LEFT JOIN Customers C
ON O.CustomerID = C.CustomerID;

## Question 4: All customers and orders (matched or not)
SELECT C.CustomerName, O.OrderID, O.Amount
FROM Customers C
LEFT JOIN Orders O
ON C.CustomerID = O.CustomerID

UNION

SELECT C.CustomerName, O.OrderID, O.Amount
FROM Customers C
RIGHT JOIN Orders O
ON C.CustomerID = O.CustomerID;

## Question 5: Customers who have not placed any orders
SELECT C.*
FROM Customers C
LEFT JOIN Orders O
ON C.CustomerID = O.CustomerID
WHERE O.OrderID IS NULL;

## Question 6: Customers who made payments but did not place orders
SELECT DISTINCT P.CustomerID
FROM Payments P
LEFT JOIN Orders O
ON P.CustomerID = O.CustomerID
WHERE O.CustomerID IS NULL;

## Question 7: All possible combinations (CROSS JOIN)
SELECT C.CustomerName, O.OrderID
FROM Customers C
CROSS JOIN Orders O;

## Question 8: Customers with Order and Payment Amount
SELECT C.CustomerName, O.Amount AS OrderAmount, P.Amount AS PaymentAmount
FROM Customers C
LEFT JOIN Orders O ON C.CustomerID = O.CustomerID
LEFT JOIN Payments P ON C.CustomerID = P.CustomerID;

## Question 9: Customers who placed orders AND made payments
SELECT DISTINCT C.*
FROM Customers C
INNER JOIN Orders O ON C.CustomerID = O.CustomerID
INNER JOIN Payments P ON C.CustomerID = P.CustomerID;