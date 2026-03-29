<?xml version="1.0"?>

<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">

<xsl:template match="/">

<html>
<head>
<title>Books Catalog</title>

<style>
    body {
        font-family: Arial;
        margin: 0;
        background-size: cover;
    }

    .container {
        width: 70%;
        margin: 40px auto;
        background: white;
        border-radius: 15px;
        box-shadow: 0 10px 25px rgba(0,0,0,0.1);
        overflow: hidden;
    }

    /* Header */
    .header {
        background: linear-gradient(to right, #7b2ff7, #1fa2ff);
        color: white;
        text-align: center;
        padding: 20px;
        font-size: 28px;
        font-weight: bold;
    }


table {
    width: 100%;
    border-collapse: collapse;
    margin-top: 15px;  /* 👈 add this line */
}
    th {
        background: #2f6fd6;
        color: white;
        padding: 15px;
        text-align: center;
        font-size: 16px;
    }

    td {
        padding: 15px;
        text-align: center;
        font-size: 15px;
        color: #1f2d3d;
    }

    /* Alternate row color */
    tr:nth-child(even) {
        background-color: #eef1f6;
    }

    tr:nth-child(odd) {
        background-color: #ffffff;
    }

    /* Price pill */
    .price {
        padding: 8px 15px;
        border-radius: 20px;
        color: white;
        font-weight: bold;
        display: inline-block;
    }

    .green { background: #2ecc71; }
    .teal { background: #16a085; }

</style>

</head>

<body>

<div class="container">

    <div class="header">Books Catalog</div>

    <table>
        <tr>
            <th>Title</th>
            <th>Author</th>
            <th>Price</th>
        </tr>

        <xsl:for-each select="books/book">
        <tr>
            <td><xsl:value-of select="title"/></td>
            <td><xsl:value-of select="author"/></td>

        <td>
            <span>
                <xsl:attribute name="class">
                    price 
                    <xsl:choose>
                        <xsl:when test="position() mod 2 = 1">green</xsl:when>
                        <xsl:otherwise>teal</xsl:otherwise>
                    </xsl:choose>
                </xsl:attribute>
                $<xsl:value-of select="price"/>
            </span>
        </td>

        </tr>
        </xsl:for-each>

    </table>

</div>

</body>
</html>

</xsl:template>

</xsl:stylesheet>

