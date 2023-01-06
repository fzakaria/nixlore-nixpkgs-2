From: "David Houston" <houstdav000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] lib.attrsets: Deprecate genAttrs with rename
Date: Fri, 06 Jan 2023 20:51:00 +0000
Message-ID: <209376.patch.16cda8904a7b@nixpkgs.nixlore.dev>
In-Reply-To: <209376@nixpkgs.nixlore.dev>
References: <209376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209376/commits/16cda8904a7b6d4ceda2b8c15e406e3423506ae8
X-GitHub-Login: cyntheticfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Create a more descriptive function name `mapListToAttrs` for `genAttrs`
as well as flip the arguments around to allow for eta reduction. Also
rename the corresponding prime function.

Additionally, correct the `genAttrs` example output to be
lexigraphically sorted as AttrSet outputs are.
---
 lib/attrsets.nix | 29 ++++++++++++++++-------------
 lib/default.nix  |  2 +-
 2 files changed, 17 insertions(+), 14 deletions(-)

diff --git a/lib/attrsets.nix b/lib/attrsets.nix
index 9339dba92fc4..2d0ca5018556 100644
--- a/lib/attrsets.nix
+++ b/lib/attrsets.nix
@@ -534,35 +534,38 @@ rec {
         in mapAttrs g;
     in recurse [] set;
 
-
   /* Generate an attribute set by mapping a function over a list of
      attribute names.
 
      Example:
-       genAttrs [ "foo" "bar" ] (name: "x_" + name)
-       => { foo = "x_foo"; bar = "x_bar"; }
+       mapListToAttrs [ "foo" "bar" ] (name: "x_" + name)
+       => { bar = "x_bar"; foo = "x_foo"; }
 
      Type:
-       genAttrs :: [ String ] -> (String -> Any) -> AttrSet
+       mapListToAttrs :: [String] -> (String -> Any) -> AttrSet
   */
-  genAttrs =
-    # Names of values in the resulting attribute set.
-    names:
-    # A function, given the name of the attribute, returns the attribute's value.
+  mapListToAttrs =
+    # A function, given a string, that produces a corresponding value
     f:
-    listToAttrs (map (n: nameValuePair n (f n)) names);
+    # The list of strings to map
+    list:
+    listToAttrs (map (n: nameValuePair n (f n)) list);
+
+  # DEPRECATED
+  genAttrs = lib.warn
+    "lib.genAttrs is deprecated, use lib.mapListToAttrs instead" (flip mapListToAttrs);
 
   /* Generate an attribute set by mapping a `NameValuePair` over a list of values.
 
      Example:
-       genAttrs' (v: lib.nameValuePair "key-${v}" "val-${v}") [ "foo" "bar" ]
+       mapListToAttrs' (v: lib.nameValuePair "key-${v}" "val-${v}") [ "foo" "bar" ]
        => { key-bar = "val-bar"; key-foo = "val-foo"; }
 
      Type:
-       genAttrs' :: (Any -> NameValuePair) -> [Any] -> AttrSet
+       mapListToAttrs' :: (Any -> NameValuePair) -> [Any] -> AttrSet
   */
-  genAttrs' =
-    # A function, given a value, returns a new `nameValuePair`
+  mapListToAttrs' =
+    # A function, given a value, returns a `nameValuePair`
     f:
     # Values to map into resources
     list:
diff --git a/lib/default.nix b/lib/default.nix
index 75164aca92d6..362b1d8aced6 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -80,7 +80,7 @@ let
       getAttrFromPath attrVals attrValues getAttrs catAttrs filterAttrs
       filterAttrsRecursive foldAttrs collect nameValuePair mapAttrs
       mapAttrs' mapAttrsToList concatMapAttrs mapAttrsRecursive mapAttrsRecursiveCond
-      genAttrs genAttrs' isDerivation toDerivation optionalAttrs
+      genAttrs mapListToAttrs mapListToAttrs' isDerivation toDerivation optionalAttrs
       zipAttrsWithNames zipAttrsWith zipAttrs recursiveUpdateUntil
       recursiveUpdate matchAttrs overrideExisting showAttrPath getOutput getBin
       getLib getDev getMan chooseDevOutputs zipWithNames zip
