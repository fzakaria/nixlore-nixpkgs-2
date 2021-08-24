From: "polykernel" <81340136+polykernel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib/attrsets: *attrByPath functions optimizations.
Date: Tue, 24 Aug 2021 01:20:16 +0000
Message-ID: <135494.patch.68139ab7fe67@nixpkgs.nixlore.dev>
In-Reply-To: <135494@nixpkgs.nixlore.dev>
References: <135494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135494/commits/68139ab7fe67991748e7c6ae8e0c892267965655
X-GitHub-Login: polykernel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Inline customized `foldr` to query/get attributes using the `elemAt` lookup
  pattern. This avoids the O(n) runtime of `tail` on each recursive call.
- Rename atDepth helper function to setDepth for clarity.
- Add relevant tests for `setAttrByPath`, `getAttrFromPath` and `attrByPath`.
- Eta reduction on the sets argument for `getAttrFromPath`.
---
 lib/attrsets.nix   | 44 ++++++++++++++++++++++++--------------------
 lib/tests/misc.nix | 15 +++++++++++++++
 2 files changed, 39 insertions(+), 20 deletions(-)

diff --git a/lib/attrsets.nix b/lib/attrsets.nix
index 31fddc59e20e..f43e4194728f 100644
--- a/lib/attrsets.nix
+++ b/lib/attrsets.nix
@@ -21,13 +21,18 @@ rec {
        attrByPath ["z" "z"] 6 x
        => 6
   */
-  attrByPath = attrPath: default: e:
-    let attr = head attrPath;
-    in
-      if attrPath == [] then e
-      else if e ? ${attr}
-      then attrByPath (tail attrPath) default e.${attr}
-      else default;
+  attrByPath = attrPath: default:
+    let
+      len = length attrPath;
+      getDepth = n: attr:
+        let
+          name = elemAt attrPath n;
+        in
+        if n == len then attr
+        else if attr ? ${name}
+        then getDepth (n + 1) attr.${name}
+        else default;
+    in getDepth 0;
 
   /* Return if an attribute from nested attribute set exists.
 
@@ -39,14 +44,13 @@ rec {
        => false
 
   */
-  hasAttrByPath = attrPath: e:
-    let attr = head attrPath;
-    in
-      if attrPath == [] then true
-      else if e ? ${attr}
-      then hasAttrByPath (tail attrPath) e.${attr}
-      else false;
-
+  hasAttrByPath = attrPath:
+    let
+      len = length attrPath;
+      checkDepth = n: attr:
+        let name = elemAt attrPath n;
+        in n == len || attr ? ${name} && checkDepth (n + 1) attr.${name};
+    in checkDepth 0;
 
   /* Return nested attribute set in which an attribute is set.
 
@@ -57,11 +61,11 @@ rec {
   setAttrByPath = attrPath: value:
     let
       len = length attrPath;
-      atDepth = n:
+      setDepth = n:
         if n == len
         then value
-        else { ${elemAt attrPath n} = atDepth (n + 1); };
-    in atDepth 0;
+        else { ${elemAt attrPath n} = setDepth (n + 1); };
+    in setDepth 0;
 
   /* Like `attrByPath' without a default value. If it doesn't find the
      path it will throw.
@@ -73,9 +77,9 @@ rec {
        getAttrFromPath ["z" "z"] x
        => error: cannot find attribute `z.z'
   */
-  getAttrFromPath = attrPath: set:
+  getAttrFromPath = attrPath:
     let errorMsg = "cannot find attribute `" + concatStringsSep "." attrPath + "'";
-    in attrByPath attrPath (abort errorMsg) set;
+    in attrByPath attrPath (abort errorMsg);
 
 
   /* Return the specified attributes from a set.
diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index 4b2e5afc1d60..02dad859f25c 100644
--- a/lib/tests/misc.nix
+++ b/lib/tests/misc.nix
@@ -313,6 +313,21 @@ runTests {
     expected = { success = false; value = false; };
   };
 
+  testGetAttrFromPath = {
+    expr = getAttrFromPath [ "a" "c" "b" ] { a = { c = { b = 1; }; }; };
+    expected = 1;
+  };
+
+  testSetAttrByPath = {
+    expr = setAttrByPath [ "a" "b" ] true;
+    expected = { a = { b = true; }; };
+  };
+
+  testAttrByPathDefault = {
+    expr = attrByPath [ "a" "b" ] 0 { a = { c = "test"; }; };
+    expected = 0;
+  };
+
   testHasAttrByPathTrue = {
     expr = hasAttrByPath ["a" "b"] { a = { b = "yey"; }; };
     expected = true;
