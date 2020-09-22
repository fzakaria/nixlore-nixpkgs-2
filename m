From: "Silvan Mosberger" <contact@infinisil.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] lib/generators.toPretty: Introduce recursion limit
Date: Tue, 22 Sep 2020 16:42:15 +0000
Message-ID: <98477.patch.63d2b394f800@nixpkgs.nixlore.dev>
In-Reply-To: <98477@nixpkgs.nixlore.dev>
References: <98477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98477/commits/63d2b394f8000c6a44a01df017c9735ef93d93ce
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows easily controlling how deep it recurses into structures
---
 lib/generators.nix | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/lib/generators.nix b/lib/generators.nix
index 501a23599f45..55713fbb2d42 100644
--- a/lib/generators.nix
+++ b/lib/generators.nix
@@ -205,13 +205,16 @@ rec {
        (This means fn is type Val -> String.) */
     allowPrettyValues ? false,
     /* If this option is true, the output is indented with newlines for attribute sets and lists */
-    multiline ? true
+    multiline ? true,
+    recursionLimit ? null,
   }@args: let
-    go = indent: v: with builtins;
+    go = depth: v: with builtins;
     let     isPath   = v: typeOf v == "path";
+            indent = lib.concatStrings (lib.genList (_: "  ") depth);
             introSpace = if multiline then "\n${indent}  " else " ";
             outroSpace = if multiline then "\n${indent}" else " ";
-    in if   isInt      v then toString v
+
+    in   if isInt      v then toString v
     else if isFloat    v then "~${toString v}"
     else if isString   v then
       let
@@ -232,8 +235,9 @@ rec {
     else if isPath     v then toString v
     else if isList     v then
       if v == [] then "[ ]"
+      else if recursionLimit != null && depth >= recursionLimit then "[ ... ]"
       else "[" + introSpace
-        + libStr.concatMapStringsSep introSpace (go (indent + "  ")) v
+        + libStr.concatMapStringsSep introSpace (go (depth + 1)) v
         + outroSpace + "]"
     else if isFunction v then
       let fna = lib.functionArgs v;
@@ -249,13 +253,14 @@ rec {
       else if v == {} then "{ }"
       else if v ? type && v.type == "derivation" then
         "<derivation ${v.drvPath}>"
+      else if recursionLimit != null && depth >= recursionLimit then "{ ... }"
       else "{" + introSpace
           + libStr.concatStringsSep introSpace (libAttr.mapAttrsToList
               (name: value:
-                "${libStr.escapeNixIdentifier name} = ${go (indent + "  ") value};") v)
+                "${libStr.escapeNixIdentifier name} = ${go (depth + 1) value};") v)
         + outroSpace + "}"
     else abort "generators.toPretty: should never happen (v = ${v})";
-  in go "";
+  in go 0;
 
   # PLIST handling
   toPlist = {}: v: let
