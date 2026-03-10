-- =========================
-- Q1 CTE Example
-- =========================
WITH ExampleCTE AS (
SELECT ProductID, ProductName, Price
FROM Products
)
SELECT * FROM ExampleCTE;


-- =========================
-- Q2 Updatable View
-- =========================
DROP VIEW IF EXISTS ProductPriceView;

CREATE VIEW ProductPriceView AS
SELECT ProductID, ProductName, Price
FROM Products;


-- =========================
-- Q3 Stored Procedure
-- =========================
DROP PROCEDURE IF EXISTS GetAllProducts;

DELIMITER //

CREATE PROCEDURE GetAllProducts()
BEGIN
SELECT * FROM Products;
END //

DELIMITER ;

CALL GetAllProducts();


-- =========================
-- Q4 Trigger
-- =========================
DROP TRIGGER IF EXISTS ExampleTrigger;

DELIMITER //

CREATE TRIGGER ExampleTrigger
AFTER INSERT ON Products
FOR EACH ROW
BEGIN
SET @msg = 'New Product Inserted';
END //

DELIMITER ;


-- =========================
-- Q5 Simple Query
-- =========================
SELECT ProductID, ProductName, Category
FROM Products;


-- =========================
-- Q6 Revenue using CTE
-- =========================
WITH RevenueCTE AS (
SELECT 
p.ProductID,
p.ProductName,
SUM(p.Price * s.Quantity) AS Revenue
FROM Products p
JOIN Sales s
ON p.ProductID = s.ProductID
GROUP BY p.ProductID, p.ProductName
)

SELECT *
FROM RevenueCTE
WHERE Revenue > 3000;


-- =========================
-- Q7 Category Summary View
-- =========================
DROP VIEW IF EXISTS vw_CategorySummary;

CREATE VIEW vw_CategorySummary AS
SELECT 
Category,
COUNT(*) AS TotalProducts,
AVG(Price) AS AveragePrice
FROM Products
GROUP BY Category;


-- =========================
-- Q8 Update using View
-- =========================
DROP VIEW IF EXISTS ProductView;

CREATE VIEW ProductView AS
SELECT ProductID, ProductName, Price
FROM Products;

UPDATE ProductView
SET Price = 1500
WHERE ProductID = 1;


-- =========================
-- Q9 Stored Procedure with Parameter
-- =========================
DROP PROCEDURE IF EXISTS GetProductsByCategory;

DELIMITER //

CREATE PROCEDURE GetProductsByCategory(IN CategoryName VARCHAR(50))
BEGIN
SELECT *
FROM Products
WHERE Category = CategoryName;
END //

DELIMITER ;

CALL GetProductsByCategory('Electronics');


-- =========================
-- Q10 Trigger for Archive
-- =========================
DROP TABLE IF EXISTS ProductArchive;

CREATE TABLE ProductArchive (
ProductID INT,
ProductName VARCHAR(100),
Category VARCHAR(50),
Price DECIMAL(10,2),
DeletedAt DATETIME
);

DROP TRIGGER IF EXISTS trg_AfterDelete;

DELIMITER //

CREATE TRIGGER trg_AfterDelete
AFTER DELETE ON Products
FOR EACH ROW
BEGIN
INSERT INTO ProductArchive
VALUES (OLD.ProductID, OLD.ProductName, OLD.Category, OLD.Price, NOW());
END //

DELIMITER ;