use pizzahut;
select * from orders;
select * from order_details;
select * from pizza_types;
select * from pizzas;


-- Which pizza has the highest price and what category is it in?

-- select pizza_types.category , max(pizzas.price) as highest_price from pizza_types 
-- join pizzas on pizza_types.pizza_type_id = pizzas.pizza_type_id group by pizza_types.category 
-- order by highest_price desc limit 1;




-- Which day had the highest total sales revenue? 

-- select o.order_date , round(sum( od.quantity * p.price ) , 2) as total_revenue from orders as o join order_details as od
-- on o.order_id = od.order_id join pizzas as p on od.pizza_id = p.pizza_id group by o.order_date order by total_revenue desc limit 1;




-- Find the least sold pizza in terms of quantity.

-- select pt.name as all_names , sum( od.quantity ) as total_quantity from pizza_types as pt
-- join pizzas as p on pt.pizza_type_id = p.pizza_type_id join order_details as od on p.pizza_id = od.pizza_id
-- group by all_names order by total_quantity asc limit 1;




-- Compare sales performance between vegetarian and non-vegetarian categories.

-- select pt.category as Category , round(sum( p.price *  od.quantity ),2) as total_sales , count( od.quantity) as total_orders
-- from pizza_types as pt join pizzas as p on pt.pizza_type_id = p.pizza_type_id join order_details as od 
-- on p.pizza_id = od.pizza_id where pt.category in ( "Chicken" , "Veggie" ) group by Category ;




-- Find the top 5 pizzas that contributed the most to overall revenue.

-- select PT.name as Pizza_Name , sum( P.price * OD.quantity ) as revenue from pizza_types as PT
-- join Pizzas as P on PT.pizza_type_id = P.pizza_type_id join order_details as OD on P.pizza_id = OD.pizza_id 
-- group by pizza_Name order by revenue desc limit 5;




-- Distribution of pizza sales by size (percentage revenue share)

-- select P.size as size_Distribution, round(sum(P.price * OD.quantity )/ (select sum(P1.price * OD1.quantity ) 
-- from pizzas as P1 join order_details as OD1 on P1.pizza_id = OD1.pizza_id ) * 100 , 2) as percentage from
-- pizzas as P join order_details as OD on P.pizza_id = OD.pizza_id 
-- group by size_Distribution order by percentage desc ;





-- Find the top 3 pizza name that generate the most revenue.

-- select PT.name as Pizza_name , round(sum(OD.quantity * P.price),2) as total_revenue from pizza_types as PT
-- join pizzas as P on PT.pizza_type_id = P.pizza_type_id join order_details as OD on P.pizza_id = OD.pizza_id 
-- group by Pizza_name order by total_revenue desc limit 3;





-- Find the most popular pizza category based on total revenue.

-- select PT.category as Category , round(sum(OD.quantity * P.price),2) as total_revenue from pizza_types as PT
-- join pizzas as P on PT.pizza_type_id = P.pizza_type_id join order_details as OD on OD.pizza_id = P.pizza_id
-- group by category order by total_revenue desc limit 1;





-- Find the day with the highest total revenue

-- select O.order_date as order_days  , round(sum(OD.quantity * P.price),2) as total_revenue from orders as O
-- join order_details as OD on O.order_id = OD.order_id join pizzas as P on OD.pizza_id = P.pizza_id
-- group by order_days order by total_revenue desc limit 1;





-- Find the top 5 most popular pizzas by total quantity sold.

-- select PT.name  as Pizza_Name , sum(OD.quantity) as total_pizzas from pizza_types as PT join pizzas as P
-- on PT.pizza_type_id = P.pizza_type_id join order_details as OD on P.pizza_id = OD.pizza_id
-- group by Pizza_Name order by total_pizzas desc limit 5;
