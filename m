From: "Mykola Orliuk" <virkony@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] lib.generators.toLua: allow disabling multiline
Date: Sun, 09 Apr 2023 20:56:00 +0000
Message-ID: <225496.patch.e9b416168a8d@nixpkgs.nixlore.dev>
In-Reply-To: <225496@nixpkgs.nixlore.dev>
References: <225496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225496/commits/e9b416168a8dc4ce8d9ebdd571e83b5162d18df5
X-GitHub-Login: ony
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/generators.nix | 24 ++++++++++++++++--------
 lib/tests/misc.nix |  9 +++++++--
 2 files changed, 23 insertions(+), 10 deletions(-)

diff --git a/lib/generators.nix b/lib/generators.nix
index 9e663abbd57b..4ecbdac3c125 100644
--- a/lib/generators.nix
+++ b/lib/generators.nix
@@ -432,6 +432,7 @@ ${expr "" v}
    Lua-inlines that can be construted by mkLuaInline function.
 
    Configuration:
+     * multiline - by default is true which results in indented block-like view.
      * indent - initial indent.
 
    Attention:
@@ -459,12 +460,19 @@ ${expr "" v}
    Type:
      toLua :: AttrSet -> Any -> String
   */
-  toLua = { indent ? "" }@args: v:
+  toLua = {
+    /* If this option is true, the output is indented with newlines for attribute sets and lists */
+    multiline ? true,
+    /* Initial indentation level */
+    indent ? ""
+  }@args: v:
     with builtins;
     let
-      indent' = "${indent}  ";
-      args' = args // { indent = indent'; };
-      concatItems = concatStringsSep ",\n";
+      innerIndent = "${indent}  ";
+      introSpace = if multiline then "\n${innerIndent}" else " ";
+      outroSpace = if multiline then "\n${indent}" else " ";
+      innerArgs = args // { indent = innerIndent; };
+      concatItems = concatStringsSep ",${introSpace}";
       isLuaInline = { _type ? null, ... }: _type == "lua-inline";
     in
     if v == null then
@@ -473,7 +481,7 @@ ${expr "" v}
       builtins.toJSON v
     else if isList v then
       (if v == [ ] then "{}" else
-      "{\n${concatItems (map (value: "${indent'}${toLua args' value}") v)}\n${indent}}")
+      "{${introSpace}${concatItems (map (value: "${toLua innerArgs value}") v)}${outroSpace}}")
     else if isAttrs v then
       (
         if isLuaInline v then
@@ -481,9 +489,9 @@ ${expr "" v}
         else if v == { } then
           "{}"
         else
-          "{\n${concatItems (
-            lib.attrsets.mapAttrsToList (key: value: "${indent'}[${builtins.toJSON key}] = ${toLua args' value}") v
-            )}\n${indent}}"
+          "{${introSpace}${concatItems (
+            lib.attrsets.mapAttrsToList (key: value: "[${builtins.toJSON key}] = ${toLua innerArgs value}") v
+            )}${outroSpace}}"
       )
     else
       abort "generators.toLua: type ${typeOf v} is unsupported";
diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index 682b1a379fc3..49336b8b9630 100644
--- a/lib/tests/misc.nix
+++ b/lib/tests/misc.nix
@@ -950,13 +950,18 @@ runTests {
   };
 
   testToLuaAttrsetWithSpaceInKey = {
-    expr = generators.toLua {} { "some space and double-quote (\")" = generators.mkLuaInline ''"abc" .. "def"''; };
+    expr = generators.toLua {} { "some space and double-quote (\")" = 42; };
     expected = ''
       {
-        ["some space and double-quote (\")"] = ("abc" .. "def")
+        ["some space and double-quote (\")"] = 42
       }'';
   };
 
+  testToLuaWithoutMultiline = {
+    expr = generators.toLua { multiline = false; } [ 41 43 ];
+    expected = ''{ 41, 43 }'';
+  };
+
   testToLuaBasicExample = {
     expr = generators.toLua {} {
       cmd = [ "typescript-language-server" "--stdio" ];
