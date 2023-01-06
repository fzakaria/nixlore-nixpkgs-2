From: "David Houston" <houstdav000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] lib.attrsets: Add genAttrs'
Date: Fri, 06 Jan 2023 20:50:59 +0000
Message-ID: <209376.patch.1a2ec7a95190@nixpkgs.nixlore.dev>
In-Reply-To: <209376@nixpkgs.nixlore.dev>
References: <209376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209376/commits/1a2ec7a9519021ff50af6bd37545d5573121839e
X-GitHub-Login: cyntheticfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add a relatively simple function to allow creating attrsets from lists with
configurable key names.

Revised to have example output order reflect lexigraphical ordering of
attrset keys.
---
 lib/attrsets.nix   | 16 ++++++++++++++++
 lib/default.nix    |  2 +-
 lib/tests/misc.nix |  8 ++++++++
 3 files changed, 25 insertions(+), 1 deletion(-)

diff --git a/lib/attrsets.nix b/lib/attrsets.nix
index 1a7b90593b1d..9339dba92fc4 100644
--- a/lib/attrsets.nix
+++ b/lib/attrsets.nix
@@ -552,6 +552,22 @@ rec {
     f:
     listToAttrs (map (n: nameValuePair n (f n)) names);
 
+  /* Generate an attribute set by mapping a `NameValuePair` over a list of values.
+
+     Example:
+       genAttrs' (v: lib.nameValuePair "key-${v}" "val-${v}") [ "foo" "bar" ]
+       => { key-bar = "val-bar"; key-foo = "val-foo"; }
+
+     Type:
+       genAttrs' :: (Any -> NameValuePair) -> [Any] -> AttrSet
+  */
+  genAttrs' =
+    # A function, given a value, returns a new `nameValuePair`
+    f:
+    # Values to map into resources
+    list:
+    listToAttrs (map f list);
+
 
   /* Check whether the argument is a derivation. Any set with
      `{ type = "derivation"; }` counts as a derivation.
diff --git a/lib/default.nix b/lib/default.nix
index 8ce1de33f5dc..75164aca92d6 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -80,7 +80,7 @@ let
       getAttrFromPath attrVals attrValues getAttrs catAttrs filterAttrs
       filterAttrsRecursive foldAttrs collect nameValuePair mapAttrs
       mapAttrs' mapAttrsToList concatMapAttrs mapAttrsRecursive mapAttrsRecursiveCond
-      genAttrs isDerivation toDerivation optionalAttrs
+      genAttrs genAttrs' isDerivation toDerivation optionalAttrs
       zipAttrsWithNames zipAttrsWith zipAttrs recursiveUpdateUntil
       recursiveUpdate matchAttrs overrideExisting showAttrPath getOutput getBin
       getLib getDev getMan chooseDevOutputs zipWithNames zip
diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index faf2b96530c1..83c59623016b 100644
--- a/lib/tests/misc.nix
+++ b/lib/tests/misc.nix
@@ -514,6 +514,14 @@ runTests {
     };
   };
 
+  testGenAttrs' = {
+    expr = genAttrs' (v: nameValuePair "key-${v}" "val-${v}") [ "foo" "bar" ];
+    expected = {
+      key-foo = "val-foo";
+      key-bar = "val-bar";
+    };
+  };
+
   # code from the example
   testRecursiveUpdateUntil = {
     expr = recursiveUpdateUntil (path: l: r: path == ["foo"]) {
