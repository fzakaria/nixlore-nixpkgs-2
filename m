From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lib/customisation: add NoMkOverridable variants of callPackage
Date: Fri, 24 Mar 2023 20:55:28 +0000
Message-ID: <222950.patch.b314792f20aa@nixpkgs.nixlore.dev>
In-Reply-To: <222950@nixpkgs.nixlore.dev>
References: <222950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222950/commits/b314792f20aa0af66b98b6b42d8f2fc22b344b02
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

in some places we want to use callPackage but don't want to inject the makeOverridable attrs
so far import with manual inherits has been used
---
 lib/customisation.nix     | 19 +++++++++++++++++--
 lib/default.nix           |  1 +
 pkgs/top-level/splice.nix |  6 ++++++
 3 files changed, 24 insertions(+), 2 deletions(-)

diff --git a/lib/customisation.nix b/lib/customisation.nix
index cb3a4b561151..a7fbbaf0965e 100644
--- a/lib/customisation.nix
+++ b/lib/customisation.nix
@@ -126,6 +126,12 @@ rec {
       };
   */
   callPackageWith = autoArgs: fn: args:
+    __callPackageWith { inherit autoArgs fn args; applyMakeOverridable = true; };
+
+  callPackageWithNoMkOverridable = autoArgs: fn: args:
+    __callPackageWith { inherit autoArgs fn args; applyMakeOverridable = false; };
+
+  __callPackageWith = { autoArgs, fn, args, applyMakeOverridable, }:
     let
       f = if lib.isFunction fn then fn else import fn;
       fargs = lib.functionArgs f;
@@ -176,19 +182,28 @@ rec {
       # Only show the error for the first missing argument
       error = errorForArg (lib.head missingArgs);
 
-    in if missingArgs == [] then makeOverridable f allArgs else throw error;
+    in if missingArgs == [] then (if applyMakeOverridable then makeOverridable f allArgs else f allArgs) else throw error;
 
 
   /* Like callPackage, but for a function that returns an attribute
      set of derivations. The override function is added to the
      individual attributes. */
   callPackagesWith = autoArgs: fn: args:
+    __callPackagesWith { inherit autoArgs fn args; applyMakeOverridable = true; };
+
+  callPackagesWithNoMkOverridable = autoArgs: fn: args:
+    __callPackagesWith { inherit autoArgs fn args; applyMakeOverridable = false; };
+
+  /* Like callPackage, but for a function that returns an attribute
+     set of derivations. The override function is added to the
+     individual attributes. */
+  __callPackagesWith = { autoArgs, fn, args, applyMakeOverridable, }:
     let
       f = if lib.isFunction fn then fn else import fn;
       auto = builtins.intersectAttrs (lib.functionArgs f) autoArgs;
       origArgs = auto // args;
       pkgs = f origArgs;
-      mkAttrOverridable = name: _: makeOverridable (newArgs: (f newArgs).${name}) origArgs;
+      mkAttrOverridable = name: _: if applyMakeOverridable then makeOverridable (newArgs: (f newArgs).${name}) origArgs else (newArgs: (f newArgs).${name}) origArgs;
     in
       if lib.isDerivation pkgs then throw
         ("function `callPackages` was called on a *single* derivation "
diff --git a/lib/default.nix b/lib/default.nix
index 0424db36b2e9..c368d70da54c 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -112,6 +112,7 @@ let
       noDepEntry fullDepEntry packEntry stringAfter;
     inherit (self.customisation) overrideDerivation makeOverridable
       callPackageWith callPackagesWith extendDerivation hydraJob
+      callPackageWithNoMkOverridable callPackagesWithNoMkOverridable
       makeScope makeScopeWithSplicing;
     inherit (self.derivations) lazyDerivation;
     inherit (self.meta) addMetaAttrs dontDistribute setName updateName
diff --git a/pkgs/top-level/splice.nix b/pkgs/top-level/splice.nix
index ce536aa1fd2f..048a173105c4 100644
--- a/pkgs/top-level/splice.nix
+++ b/pkgs/top-level/splice.nix
@@ -146,6 +146,12 @@ in
 
   newScope = extra: lib.callPackageWith (splicedPackagesWithXorg // extra);
 
+  callPackageNoMkOverridable = pkgs.newScopeNoMkOverridable { };
+
+  callPackagesNoMkOverridable = lib.callPackagesWithNoMkOverridable splicedPackagesWithXorg;
+
+  newScopeNoMkOverridable = extra: lib.callPackageWithNoMkOverridable (splicedPackagesWithXorg // extra);
+
   # prefill 2 fields of the function for convenience
   makeScopeWithSplicing = lib.makeScopeWithSplicing splicePackages pkgs.newScope;
 
