From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] lib.types.functionTo: Add pseudo-attr to generated docs
Date: Fri, 13 May 2022 07:11:21 +0000
Message-ID: <172813.patch.062bc5e74a89@nixpkgs.nixlore.dev>
In-Reply-To: <172813@nixpkgs.nixlore.dev>
References: <172813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172813/commits/062bc5e74a8905d5f1b8573155c558a4d56e55d4
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/types.nix                                     |  2 +-
 nixos/lib/make-options-doc/options-to-docbook.xsl | 14 +++++++++++++-
 2 files changed, 14 insertions(+), 2 deletions(-)

diff --git a/lib/types.nix b/lib/types.nix
index 70d22d91b6b5..0be9db308511 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -526,7 +526,7 @@ rec {
       check = isFunction;
       merge = loc: defs:
         fnArgs: (mergeDefinitions (loc ++ [ "[function body]" ]) elemType (map (fn: { inherit (fn) file; value = fn.value fnArgs; }) defs)).mergedValue;
-      getSubOptions = elemType.getSubOptions;
+      getSubOptions = prefix: elemType.getSubOptions (prefix ++ [ "[function body]" ]);
       getSubModules = elemType.getSubModules;
       substSubModules = m: functionTo (elemType.substSubModules m);
       functor = (defaultFunctor "functionTo") // { wrapped = elemType; };
diff --git a/nixos/lib/make-options-doc/options-to-docbook.xsl b/nixos/lib/make-options-doc/options-to-docbook.xsl
index b286f7b5e2c0..49b189ee303b 100644
--- a/nixos/lib/make-options-doc/options-to-docbook.xsl
+++ b/nixos/lib/make-options-doc/options-to-docbook.xsl
@@ -20,7 +20,19 @@
       <title>Configuration Options</title>
       <variablelist xml:id="configuration-variable-list">
         <xsl:for-each select="attrs">
-          <xsl:variable name="id" select="concat('opt-', str:replace(str:replace(str:replace(str:replace(attr[@name = 'name']/string/@value, '*', '_'), '&lt;', '_'), '>', '_'), ':', '_'))" />
+          <xsl:variable name="id" select="
+            concat('opt-',
+              str:replace(str:replace(str:replace(str:replace(str:replace(str:replace(str:replace(
+                attr[@name = 'name']/string/@value,
+                '*', '_'),
+                '&lt;', '_'),
+                ' ', '_'),
+                '>', '_'),
+                '[', '_'),
+                ']', '_'),
+                ':', '_')
+              )
+          " />
           <varlistentry>
             <term xlink:href="#{$id}">
               <xsl:attribute name="xml:id"><xsl:value-of select="$id"/></xsl:attribute>
