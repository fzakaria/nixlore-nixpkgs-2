From: "Ivan Trubach" <mr.trubach@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] init: lib.collect'
Date: Fri, 17 Mar 2023 06:45:52 +0000
Message-ID: <221608.patch.479f523abf73@nixpkgs.nixlore.dev>
In-Reply-To: <221608@nixpkgs.nixlore.dev>
References: <221608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221608/commits/479f523abf73272dd682b524a262ec090c4ce46e
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change adds lib.collect' function, an advanced version of
lib.collect, that exposes both attribute path and value for the
predicate.
---
 lib/attrsets.nix   | 52 ++++++++++++++++++++++++++++++++++++++++++++++
 lib/default.nix    |  8 +++----
 lib/tests/misc.nix | 39 ++++++++++++++++++++++++++++++++++
 3 files changed, 95 insertions(+), 4 deletions(-)

diff --git a/lib/attrsets.nix b/lib/attrsets.nix
index d9a6eab0603e..de609cba3fea 100644
--- a/lib/attrsets.nix
+++ b/lib/attrsets.nix
@@ -444,6 +444,58 @@ rec {
     else
       [];
 
+  /* Recursively collect values produced by function `f` that verify a given
+     predicate named `pred` from the set `attrs`. The recursion is stopped
+     when the predicate is verified.
+
+     If `pred` verifies the given `attrs` set, the result is a list with a
+     single element `f [ ] attrs`.
+
+     Attention:
+       Using this function on attribute sets that refer to themselves will cause
+       infinite recursion if the predicate allows that.
+
+     Example:
+       collect'
+         (_: v: isDerivation v)
+         (path: value: { inherit path value; })
+         {
+           a = «derivation 1»;
+           b = {
+             c = «derivation 2»;
+           };
+           not-a-derivation = 42;
+         }
+       => [
+            { path = [ "a" ]; value = «derivation 1»; }
+            { path = [ "b" "c" ]; value = «derivation 2»; }
+          ]
+
+     Type:
+       collect' :: ([String] -> a -> Bool) -> ([String] -> a -> b) -> AttrSet -> [b]
+  */
+  collect' =
+  # Given an attribute's path and value, determine if recursion should stop.
+  pred:
+  # Given an attribute's path and value, produce the value to collect.
+  f:
+  # The attribute set to recursively collect.
+  attrs:
+    let
+      recurse = prefix: attrs:
+        concatMap
+          (name: visit (prefix ++ [ name ]) attrs.${name})
+          (attrNames attrs);
+      visit = path: value:
+        if pred path value then
+          [ (f path value) ]
+        else if isAttrs value then
+          recurse path value
+        else
+          [ ];
+    in
+    visit [ ] attrs;
+
   /* Return the cartesian product of attribute set value combinations.
 
     Example:
diff --git a/lib/default.nix b/lib/default.nix
index 0424db36b2e9..220c1bca7fef 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -78,10 +78,10 @@ let
       composeManyExtensions makeExtensible makeExtensibleWithCustomName;
     inherit (self.attrsets) attrByPath hasAttrByPath setAttrByPath
       getAttrFromPath attrVals attrValues getAttrs catAttrs filterAttrs
-      filterAttrsRecursive foldlAttrs foldAttrs collect nameValuePair mapAttrs
-      mapAttrs' mapAttrsToList concatMapAttrs mapAttrsRecursive mapAttrsRecursiveCond
-      genAttrs isDerivation toDerivation optionalAttrs
-      zipAttrsWithNames zipAttrsWith zipAttrs recursiveUpdateUntil
+      filterAttrsRecursive foldlAttrs foldAttrs collect collect'
+      nameValuePair mapAttrs mapAttrs' mapAttrsToList concatMapAttrs
+      mapAttrsRecursive mapAttrsRecursiveCond genAttrs isDerivation toDerivation
+      optionalAttrs zipAttrsWithNames zipAttrsWith zipAttrs recursiveUpdateUntil
       recursiveUpdate matchAttrs overrideExisting showAttrPath getOutput getBin
       getLib getDev getMan chooseDevOutputs zipWithNames zip
       recurseIntoAttrs dontRecurseIntoAttrs cartesianProductOfSets
diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index baa382f3e589..6eb6ea0f6c0f 100644
--- a/lib/tests/misc.nix
+++ b/lib/tests/misc.nix
@@ -564,6 +564,45 @@ runTests {
     };
   };
 
+  # code from the example
+  testCollect'Example = let
+    drvf = name: derivation { inherit name; builder = "builder"; system = "system"; };
+    drv1 = drvf "drv1";
+    drv2 = drvf "drv2";
+  in {
+    expr = collect'
+      (_: v: isDerivation v)
+      (path: value: { inherit path value; })
+      {
+        a = drv1;
+        b = {
+          c = drv2;
+        };
+        not-a-derivation = 42;
+      };
+    expected = [
+      { path = [ "a" ]; value = drv1; }
+      { path = [ "b" "c" ]; value = drv2; }
+    ];
+  };
+
+  testCollect'TopLevel = let
+    attrs = {
+      a = 1;
+      b = {
+        c = 2;
+      };
+    };
+  in {
+    expr = collect'
+      (_: _: true)
+      (path: value: { inherit path value; })
+      attrs;
+    expected = [
+      { path = [ ]; value = attrs; }
+    ];
+  };
+
   # code from the example
   testRecursiveUpdateUntil = {
     expr = recursiveUpdateUntil (path: l: r: path == ["foo"]) {
