-- QUESTION ONE

-- To Transform the provided table to adhere to 1NF:
-- STEPS
   -- 1. Create the products table separately and insert only the product-related details into the products' table 
   -- 2. Create the orders table and insert the order data
   -- 3. Create the order_details table and insert the oder details and link the three tables using primary and foreign keys

CREATE TABLE products(
    product_id INT(10) PRIMARY KEY,
    product_name VARCHAR(100)

);

-- Insert into the products table
INSERT INTO products(
            product_id,
            product_name)
VALUES(1, "Laptop"),
    (2, "Mouse"),
    (3, "Tablet"),
    (4, "Keyboard"),
    (5, "Phone");

CREATE TABLE orders(
    order_id INT(10) PRIMARY KEY,
    customer_name VARCHAR(100)

);


CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_name VARCHAR(100)
);

-- insering into orders table
INSERT INTO orders (order_id, customer_name)
VALUES
  (101, 'John Doe'),
  (102, 'Jane Smith'),
  (103, 'Emily Clark');


-- Insert into orderDetails table
CREATE TABLE orderDetails (
    order_id INT,
    product_id INT,
    PRIMARY KEY (order_id, product_id),
    FOREIGN KEY(order_id) REFERENCES orders(order_id),
    FOREIGN KEY(product_id) REFERENCES products(product_id)
    );

-- Insert the order details in its own table 
INSERT INTO orderDetails (order_id, product_id)
VALUES
  (101, 1),
  (101, 2),
  (102, 3),
  (102, 4),
  (102, 2),
  (103, 5);

  


/* QUESTION TWO
     SQL query to transform table into 2NF by removing partial dependencies. Ensuring that each non-key column fully depends on the entire primary key.
     STEPS
      1. Split the OrderDetails table into two separate tables (orders table and orderItems table)
      2. Separate the data by spliting into the related tables
*/
CREATE TABLE Orders (
    order_id INT PRIMARY KEY,
    customer_name VARCHAR(100)
);

-- Insert the order- related data into the orders table
INSERT INTO orders (order_id, customer_name) VALUES
(101, 'John Doe'),
(102, 'Jane Smith'),
(103, 'Emily Clark');



-- Create the OrderItems table
CREATE TABLE OrderItems (
    order_id INT,
    product VARCHAR(100),
    quantity INT,
    PRIMARY KEY (order_id, product),
    FOREIGN KEY (order_id) REFERENCES orders(order_id)
);

-- inserting into the OrderItems table
INSERT INTO OrderItems (order_id, product, quantity) VALUES
(101, 'Laptop', 2),
(101, 'Mouse', 1),
(102, 'Tablet', 3),
(102, 'Keyboard', 1),
(102, 'Mouse', 2),
(103, 'Phone', 1);




