From: "Ryan Burns" <rtburns@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib/attrsets: add filterAttrsRecursiveCond function
Date: Sun, 17 Oct 2021 01:15:21 +0000
Message-ID: <141934.patch.7cc1b04f796f@nixpkgs.nixlore.dev>
In-Reply-To: <141934@nixpkgs.nixlore.dev>
References: <141934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141934/commits/7cc1b04f796ff2ff95fc0a8403dd3343f0cede99
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

based on the mapAttrsRecursive{,Cond} functions
---
 lib/attrsets.nix | 31 ++++++++++++++++++++++++++++---
 lib/default.nix  |  1 +
 2 files changed, 29 insertions(+), 3 deletions(-)

diff --git a/lib/attrsets.nix b/lib/attrsets.nix
index c68806912321..ed7161841791 100644
--- a/lib/attrsets.nix
+++ b/lib/attrsets.nix
@@ -697,8 +697,33 @@ rec {
 
     :::
   */
-  filterAttrsRecursive =
-    pred: set:
+  filterAttrsRecursive = filterAttrsRecursiveCond (_: true);
+
+  /**
+    Like `filterAttrsRecursive', but it takes an additional predicate that tells it whether to recurse into an attribute set.
+    If the predicate returns false, `filterAttrsRecursiveCond' does not recurse, but instead applies the filtering function.
+    If the predicate returns true, it does recurse, and does not apply the filtering function.
+
+    :::{#filter-attrs-recursive-cond-example .example}
+    # Filter over an leaf attributes defined by a condition
+
+    Filter derivations according to their `name` attribute.
+    Derivations are identified as attribute sets that contain `{ type = "derivation"; }`.
+    ```nix
+    filterAttrsRecursiveCond
+      (as: !(as ? "type" && as.type == "derivation"))
+      (x: x.name != "foo")
+      attrs
+    ```
+    :::
+
+    # Type:
+    ```
+    filterAttrsRecursiveCond :: (AttrSet -> Bool) -> (String -> a -> Bool) -> AttrSet -> AttrSet
+    ```
+  */
+  filterAttrsRecursiveCond =
+    cond: pred: set:
     listToAttrs (
       concatMap (
         name:
@@ -707,7 +732,7 @@ rec {
         in
         if pred name v then
           [
-            (nameValuePair name (if isAttrs v then filterAttrsRecursive pred v else v))
+            (nameValuePair name (if isAttrs v && cond v then filterAttrsRecursiveCond cond pred v else v))
           ]
         else
           [ ]
diff --git a/lib/default.nix b/lib/default.nix
index 875a1b9bb3ef..023f022e739c 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -195,6 +195,7 @@ let
         catAttrs
         filterAttrs
         filterAttrsRecursive
+        filterAttrsRecursiveCond
         foldlAttrs
         foldAttrs
         collect
