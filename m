From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixosOptionsDoc: refactor
Date: Fri, 13 May 2022 07:11:23 +0000
Message-ID: <172813.patch.0b02135d3bdf@nixpkgs.nixlore.dev>
In-Reply-To: <172813@nixpkgs.nixlore.dev>
References: <172813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172813/commits/0b02135d3bdf49f9154f60e7a4c9d54d5e0ee70d
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks to Infinisil for pointing this out.
---
 nixos/lib/make-options-doc/options-to-docbook.xsl | 14 ++++----------
 1 file changed, 4 insertions(+), 10 deletions(-)

diff --git a/nixos/lib/make-options-doc/options-to-docbook.xsl b/nixos/lib/make-options-doc/options-to-docbook.xsl
index 49b189ee303b..607db4bb21ba 100644
--- a/nixos/lib/make-options-doc/options-to-docbook.xsl
+++ b/nixos/lib/make-options-doc/options-to-docbook.xsl
@@ -22,17 +22,11 @@
         <xsl:for-each select="attrs">
           <xsl:variable name="id" select="
             concat('opt-',
-              str:replace(str:replace(str:replace(str:replace(str:replace(str:replace(str:replace(
+              translate(
                 attr[@name = 'name']/string/@value,
-                '*', '_'),
-                '&lt;', '_'),
-                ' ', '_'),
-                '>', '_'),
-                '[', '_'),
-                ']', '_'),
-                ':', '_')
-              )
-          " />
+                '*&lt; >[]:',
+                '_______'
+            ))" />
           <varlistentry>
             <term xlink:href="#{$id}">
               <xsl:attribute name="xml:id"><xsl:value-of select="$id"/></xsl:attribute>
