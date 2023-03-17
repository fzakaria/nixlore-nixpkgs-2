From: "Ivan Trubach" <mr.trubach@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] init: lib.flattenAttrs
Date: Fri, 17 Mar 2023 06:45:53 +0000
Message-ID: <221608.patch.d65b3968a0a1@nixpkgs.nixlore.dev>
In-Reply-To: <221608@nixpkgs.nixlore.dev>
References: <221608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221608/commits/d65b3968a0a1eb7659b75b78160c6b75dde3ee57
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change adds lib.flattenAttrs function that flattens an attribute
set. Along with lib.collect', it is mostly inteded for use with Nix
flakes where packages must be a flat attribute set of derivations. That
is, this allows flakes to define packages (or other outputs) as a tree
of derivations (or other types) and flatten them before exposing.

In particular, this is useful for flakes that want to expose
cross-compiled variants of packages so the user can run, for example,
`nix build path:.#go-linux-amd64-v3` independent of the current system
(as in `packages.${system}`). In this case, Go is used as an example
since the build system has an excellent support for cross-compilation
out-of-the-box (assuming Cgo is disabled).
---
 lib/attrsets.nix   | 47 +++++++++++++++++++++++++++++++
 lib/default.nix    |  2 +-
 lib/tests/misc.nix | 70 ++++++++++++++++++++++++++++++++++++++++++++++
 3 files changed, 118 insertions(+), 1 deletion(-)

diff --git a/lib/attrsets.nix b/lib/attrsets.nix
index de609cba3fea..8eb017ea3d10 100644
--- a/lib/attrsets.nix
+++ b/lib/attrsets.nix
@@ -496,6 +496,53 @@ rec {
     in
     visit [ ] attrs;
 
+  /* Flatten an attribute set `attrs` with nested attributes where leaf nodes
+     verify a given predicate named `pred`. That is, a flattened set will have
+     all leaf values at top level. Attribute paths are transformed to names
+     using the function `f`.
+
+     Attention:
+       Using this function on attribute sets that refer to themselves will cause
+       infinite recursion if the predicate allows that.
+
+     Example:
+       flattenAttrs
+         isDerivation
+         (concatStringsSep "-")
+         {
+           foo = «derivation 1»;
+           bar = {
+             linux = «derivation 2»;
+             darwin = «derivation 3»;
+           };
+           baz = {
+             brr = 42;
+           };
+         }
+       => {
+            foo = «derivation 1»;
+            bar-linux = «derivation 2»;
+            bar-darwin = «derivation 3»;
+            baz-brr = 42;
+          }
+
+     Type:
+       flattenAttrs :: (Any -> Bool) -> ([String] -> String) -> AttrSet -> AttrSet
+  */
+  flattenAttrs =
+  # Given an attribute's value, determine if recursion should stop.
+  pred:
+  # Given an attribute's path, produce the top-level name in new attribute set.
+  f:
+  # The attribute set to recursively flatten.
+  attrs:
+    if pred attrs then attrs
+    else
+      listToAttrs (map (x: nameValuePair (f x.path) x.value) (collect'
+        (_: v: pred v || !isAttrs v)
+        (path: value: { inherit path value; })
+        attrs));
+
   /* Return the cartesian product of attribute set value combinations.
 
     Example:
diff --git a/lib/default.nix b/lib/default.nix
index 220c1bca7fef..218a133bd9d4 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -78,7 +78,7 @@ let
       composeManyExtensions makeExtensible makeExtensibleWithCustomName;
     inherit (self.attrsets) attrByPath hasAttrByPath setAttrByPath
       getAttrFromPath attrVals attrValues getAttrs catAttrs filterAttrs
-      filterAttrsRecursive foldlAttrs foldAttrs collect collect'
+      filterAttrsRecursive foldlAttrs foldAttrs collect collect' flattenAttrs
       nameValuePair mapAttrs mapAttrs' mapAttrsToList concatMapAttrs
       mapAttrsRecursive mapAttrsRecursiveCond genAttrs isDerivation toDerivation
       optionalAttrs zipAttrsWithNames zipAttrsWith zipAttrs recursiveUpdateUntil
diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index 6eb6ea0f6c0f..50d2355a18be 100644
--- a/lib/tests/misc.nix
+++ b/lib/tests/misc.nix
@@ -603,6 +603,76 @@ runTests {
     ];
   };
 
+  # code from the example
+  testFlattenAttrsExample = let
+    drvf = name: derivation { inherit name; builder = "builder"; system = "system"; };
+    drv1 = drvf "drv1";
+    drv2 = drvf "drv2";
+    drv3 = drvf "drv3";
+  in {
+    expr = flattenAttrs
+      isDerivation
+      (concatStringsSep "-")
+      {
+        foo = drv1;
+        bar = {
+          linux = drv2;
+          darwin = drv3;
+        };
+        baz = {
+          brr = 42;
+        };
+      };
+    expected = {
+      foo = drv1;
+      bar-linux = drv2;
+      bar-darwin = drv3;
+      baz-brr = 42;
+    };
+  };
+
+  testFlattenAttrsShortestDuplicateTakesPrecedence = {
+    expr = flattenAttrs
+      (_: false) # always recurse
+      (concatStringsSep "-")
+      {
+        foo = {
+          bar = 1;
+        };
+        foo-bar = 2;
+
+        a = {
+          b = {
+            c = 1;
+          };
+          b-c = 2;
+        };
+        a-b-c = 3;
+      };
+    expected = {
+      foo-bar = 1;
+      a-b-c = 1;
+    };
+  };
+
+  testFlattenAttrsNoRecurse = let
+    attrs = {
+      a = {
+        b = {
+          c = 1;
+        };
+        b-c = 2;
+      };
+      a-b-c = 3;
+    };
+  in {
+    expr = flattenAttrs
+      (_: true)
+      (throw "never recurses")
+      attrs;
+    expected = attrs;
+  };
+
   # code from the example
   testRecursiveUpdateUntil = {
     expr = recursiveUpdateUntil (path: l: r: path == ["foo"]) {
