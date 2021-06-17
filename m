From: "Silvan Mosberger" <contact@infinisil.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib/customisation: Use lists of attrsets for callPackageWith
Date: Thu, 17 Jun 2021 22:47:53 +0000
Message-ID: <127272.patch.3351cfc20021@nixpkgs.nixlore.dev>
In-Reply-To: <127272@nixpkgs.nixlore.dev>
References: <127272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127272/commits/3351cfc200218c2630d34d6c122dc50abab59956
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit allows `callPackage[s]With` to take a list of attrsets as the
autoArgs instead. Doing this allows for a very easy optimization: When
we want to `callPackageWith` two (or more) attribute sets, instead of
having to // them together, which has to allocate a _new_ attribute set
that can store both sides, we can just pass them as two separate
attribute sets instead. The callPackageWith then first intersects these
two attribute sets with the function arguments before merging them.
Because the number of function arguments is usually rather small, we
never allocate any new big attribute sets.

We essentially just use the fact that

  intersectAttrs funArgs (a // b) == intersectAttrs funArgs a // intersectAttrs funArgs b

to our advantage to not have to allocate huge attribute sets when a or
b are already huge.

In my measurements, this patch saves about up to 10% of memory usage
when evaluating packages!
---
 lib/customisation.nix     | 24 ++++++++++++++++++------
 pkgs/top-level/splice.nix |  6 ++++--
 2 files changed, 22 insertions(+), 8 deletions(-)

diff --git a/lib/customisation.nix b/lib/customisation.nix
index c17cb0d0f8e5..95dab69d241a 100644
--- a/lib/customisation.nix
+++ b/lib/customisation.nix
@@ -117,7 +117,13 @@ rec {
   callPackageWith = autoArgs: fn: args:
     let
       f = if lib.isFunction fn then fn else import fn;
-      auto = builtins.intersectAttrs (lib.functionArgs f) autoArgs;
+      funArgs = lib.functionArgs f;
+      auto =
+        if lib.isList autoArgs then
+          lib.foldl' (args: elem:
+            args // builtins.intersectAttrs funArgs elem
+          ) {} autoArgs
+        else builtins.intersectAttrs funArgs autoArgs;
     in makeOverridable f (auto // args);
 
 
@@ -127,7 +133,13 @@ rec {
   callPackagesWith = autoArgs: fn: args:
     let
       f = if lib.isFunction fn then fn else import fn;
-      auto = builtins.intersectAttrs (lib.functionArgs f) autoArgs;
+      funArgs = lib.functionArgs f;
+      auto =
+        if lib.isList autoArgs then
+          lib.foldl' (args: elem:
+            args // builtins.intersectAttrs funArgs elem
+          ) {} autoArgs
+        else builtins.intersectAttrs funArgs autoArgs;
       origArgs = auto // args;
       pkgs = f origArgs;
       mkAttrOverridable = name: _: makeOverridable (newArgs: (f newArgs).${name}) origArgs;
@@ -207,8 +219,8 @@ rec {
      which can form the parent scope for later package sets. */
   makeScope = newScope: f:
     let self = f self // {
-          newScope = scope: newScope (self // scope);
-          callPackage = self.newScope {};
+          newScope = scope: newScope ([ self ] ++ lib.toList scope);
+          callPackage = self.newScope [];
           overrideScope = g: lib.warn
             "`overrideScope` (from `lib.makeScope`) is deprecated. Do `overrideScope' (self: super: { … })` instead of `overrideScope (super: self: { … })`. All other overrides have the parameters in that order, including other definitions of `overrideScope`. This was the only definition violating the pattern."
             (makeScope newScope (lib.fixedPoints.extends (lib.flip g) f));
@@ -229,9 +241,9 @@ rec {
         pkgsHostTarget = self; # Not `otherSplices.selfHostTarget`;
         pkgsTargetTarget = otherSplices.selfTargetTarget;
       };
-      spliced = extra spliced0 // spliced0 // keep self;
+      spliced = [ (extra spliced0) spliced0 (keep self) ];
       self = f self // {
-        newScope = scope: newScope (spliced // scope);
+        newScope = scope: newScope (spliced ++ lib.toList scope);
         callPackage = newScope spliced; # == self.newScope {};
         # N.B. the other stages of the package set spliced in are *not*
         # overridden.
diff --git a/pkgs/top-level/splice.nix b/pkgs/top-level/splice.nix
index a093442d3698..9a0b4014b790 100644
--- a/pkgs/top-level/splice.nix
+++ b/pkgs/top-level/splice.nix
@@ -113,10 +113,12 @@ let
     inherit (pkgs.stdenv) buildPlatform targetPlatform hostPlatform;
   };
 
-  splicedPackagesWithXorg = splicedPackages // builtins.removeAttrs splicedPackages.xorg [
+  splicedXorg = builtins.removeAttrs splicedPackages.xorg [
     "callPackage" "newScope" "overrideScope" "packages"
   ];
 
+  splicedPackagesWithXorg = [ splicedPackages splicedXorg ];
+
 in
 
 {
@@ -129,7 +131,7 @@ in
 
   callPackages = lib.callPackagesWith splicedPackagesWithXorg;
 
-  newScope = extra: lib.callPackageWith (splicedPackagesWithXorg // extra);
+  newScope = extra: lib.callPackageWith (splicedPackagesWithXorg ++ lib.toList extra);
 
   # Haskell package sets need this because they reimplement their own
   # `newScope`.
