create database zepto;
use zepto;
CREATE TABLE products (
    Category VARCHAR(100),
    name VARCHAR(200),
    mrp DECIMAL(10,2),
    discountPercent DECIMAL(5,2),
    availableQuantity INT,
    discountedSellingPrice DECIMAL(10,2),
    weightInGms DECIMAL(10,2),
    outOfStock VARCHAR(10),
    quantity INT
);

-- Queries
select*from products;

-- a) Total Orders
SELECT COUNT(*) AS TotalOrders FROM products;

-- b) Gender wise Orders
SELECT Gender, COUNT(*) AS Orders
FROM products
GROUP BY Gender;

-- c) Top 5 Products by Sales
SELECT Product, SUM(Quantity*Price) AS TotalSales
FROM products
GROUP BY Product
ORDER BY TotalSales DESC
LIMIT 5;

-- d) Category-wise Avg Order Value
SELECT Category, AVG(Quantity*Price) AS AvgOrderValue
FROM products
GROUP BY Category;

-- e) Monthly Sales Trend
SELECT DATE_FORMAT(OrderDate, '%Y-%m') AS Month, SUM(Quantity*Price) AS TotalSales
FROM products
GROUP BY Month
ORDER BY Month;