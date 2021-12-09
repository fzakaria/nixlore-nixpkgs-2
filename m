From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] pkgs/top-level: remove unused bindings
Date: Thu, 09 Dec 2021 17:46:56 +0000
Message-ID: <149892.patch.a243bd619d33@nixpkgs.nixlore.dev>
In-Reply-To: <149892@nixpkgs.nixlore.dev>
References: <149892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149892/commits/a243bd619d330e423198c3670477d97db16a31ea
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/agda-packages.nix        |  2 +-
 pkgs/top-level/darwin-packages.nix      |  4 ++--
 pkgs/top-level/dhall-packages.nix       |  2 +-
 pkgs/top-level/dotnet-packages.nix      |  2 +-
 pkgs/top-level/emscripten-packages.nix  |  2 +-
 pkgs/top-level/haskell-packages.nix     |  4 ++--
 pkgs/top-level/java-packages.nix        |  3 ---
 pkgs/top-level/ocaml-packages.nix       |  2 +-
 pkgs/top-level/octave-packages.nix      |  7 +------
 pkgs/top-level/python-packages.nix      |  4 ++--
 pkgs/top-level/release-alternatives.nix |  2 +-
 pkgs/top-level/release-cross.nix        |  2 +-
 pkgs/top-level/release-haskell.nix      |  2 +-
 pkgs/top-level/release-lib.nix          |  2 +-
 pkgs/top-level/release-python.nix       |  2 +-
 pkgs/top-level/stage.nix                | 26 ++++++++++++-------------
 16 files changed, 30 insertions(+), 38 deletions(-)

diff --git a/pkgs/top-level/agda-packages.nix b/pkgs/top-level/agda-packages.nix
index 18c32b9a9d92..e7f62a856803 100644
--- a/pkgs/top-level/agda-packages.nix
+++ b/pkgs/top-level/agda-packages.nix
@@ -11,7 +11,7 @@ let
   in {
     inherit mkDerivation;
 
-    lib = lib.extend (final: prev: import ../build-support/agda/lib.nix { lib = prev; });
+    lib = lib.extend (_final: prev: import ../build-support/agda/lib.nix { lib = prev; });
 
     agda = withPackages [] // {
       inherit withPackages;
diff --git a/pkgs/top-level/darwin-packages.nix b/pkgs/top-level/darwin-packages.nix
index d6ee88bc4f5e..bc1862087849 100644
--- a/pkgs/top-level/darwin-packages.nix
+++ b/pkgs/top-level/darwin-packages.nix
@@ -23,7 +23,7 @@ let
 in
 
 lib.makeScopeWithSplicing splicePackages newScope otherSplices (_: {}) (spliced: spliced.apple_sdk.frameworks) (self: let
-  inherit (self) mkDerivation callPackage;
+  inherit (self) callPackage;
 
   # Must use pkgs.callPackage to avoid infinite recursion.
 
@@ -183,7 +183,7 @@ impure-cmds // appleSourcePackages // chooseLibs // {
       # This may seem unimportant, but without it packages (e.g., bacula) will
       # fail with linker errors referring ___CFConstantStringClassReference.
       # It's not clear to me why some packages need this extra setup.
-      lib.overrideDerivation apple_sdk.frameworks.CoreFoundation (drv: {
+      lib.overrideDerivation apple_sdk.frameworks.CoreFoundation (_drv: {
         setupHook = null;
       })
     else callPackage ../os-specific/darwin/swift-corelibs/corefoundation.nix { };
diff --git a/pkgs/top-level/dhall-packages.nix b/pkgs/top-level/dhall-packages.nix
index 646f2b7e9d39..1e5f703beb28 100644
--- a/pkgs/top-level/dhall-packages.nix
+++ b/pkgs/top-level/dhall-packages.nix
@@ -1,6 +1,6 @@
 { lib
 , newScope
-, overrides ? (self: super: {})
+, overrides ? (_self: _super: {})
 }:
 
 let
diff --git a/pkgs/top-level/dotnet-packages.nix b/pkgs/top-level/dotnet-packages.nix
index 10188cee9148..07f2adac3835 100644
--- a/pkgs/top-level/dotnet-packages.nix
+++ b/pkgs/top-level/dotnet-packages.nix
@@ -178,7 +178,7 @@ let self = dotnetPackages // overrides; dotnetPackages = with self; {
   };
 
   Dafny = let
-    z3 = pkgs.z3.overrideAttrs (oldAttrs: rec {
+    z3 = pkgs.z3.overrideAttrs (_oldAttrs: rec {
       version = "4.8.4";
       name = "z3-${version}";
 
diff --git a/pkgs/top-level/emscripten-packages.nix b/pkgs/top-level/emscripten-packages.nix
index bc91b9e26a4f..9c4473b93367 100644
--- a/pkgs/top-level/emscripten-packages.nix
+++ b/pkgs/top-level/emscripten-packages.nix
@@ -9,7 +9,7 @@ rec {
   json_c = (pkgs.json_c.override {
     stdenv = pkgs.emscriptenStdenv;
   }).overrideDerivation
-    (old: {
+    (_old: {
       nativeBuildInputs = [ pkg-config cmake ];
       propagatedBuildInputs = [ zlib ];
       configurePhase = ''
diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
index 378c2c4385bd..e74c2951895c 100644
--- a/pkgs/top-level/haskell-packages.nix
+++ b/pkgs/top-level/haskell-packages.nix
@@ -33,7 +33,7 @@ let
     overrides = pkgs.haskell.packageOverrides;
   };
 
-  bootstrapPackageSet = self: super: {
+  bootstrapPackageSet = _self: super: {
     mkDerivation = drv: super.mkDerivation (drv // {
       doCheck = false;
       doHaddock = false;
@@ -174,7 +174,7 @@ in {
   };
 
   # Default overrides that are applied to all package sets.
-  packageOverrides = self : super : {};
+  packageOverrides = _self : _super : {};
 
   # Always get compilers from `buildPackages`
   packages = let bh = buildPackages.haskell; in {
diff --git a/pkgs/top-level/java-packages.nix b/pkgs/top-level/java-packages.nix
index 160f51cf43c5..6835ed8c53bc 100644
--- a/pkgs/top-level/java-packages.nix
+++ b/pkgs/top-level/java-packages.nix
@@ -61,9 +61,6 @@ in {
       headless = openjdk.override { headless = true; };
     };
 
-    openjdkDarwinMissing = version:
-      abort "OpenJDK ${builtins.toString version} is currently not supported on Darwin by nixpkgs.";
-
   in rec {
 
     adoptopenjdk-8 = mkAdoptopenjdk
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 5a4a03fda066..f8acf5370b98 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -1,7 +1,7 @@
 { lib, newScope, pkgs, config }:
 
 let
-  liftJaneStreet = self: super: super.janeStreet // super;
+  liftJaneStreet = _self: super: super.janeStreet // super;
 
   mkOcamlPackages = ocaml:
     (lib.makeScope newScope (self: with self;
diff --git a/pkgs/top-level/octave-packages.nix b/pkgs/top-level/octave-packages.nix
index 3895d7871f91..c0e3d411e143 100644
--- a/pkgs/top-level/octave-packages.nix
+++ b/pkgs/top-level/octave-packages.nix
@@ -23,7 +23,7 @@ with lib;
 
 makeScope newScope (self:
   let
-    inherit (octave) blas lapack gfortran python texinfo gnuplot;
+    inherit (octave) python;
 
     callPackage = self.callPackage;
 
@@ -33,11 +33,6 @@ makeScope newScope (self:
       inherit computeRequiredOctavePackages;
     };
 
-    wrapOctave = callPackage ../development/interpreters/octave/wrap-octave.nix {
-      inherit octave;
-      inherit (pkgs) makeSetupHook makeWrapper;
-    };
-
     # Given a list of required Octave package derivations, get a list of
     # ALL required Octave packages needed for the ones specified to run.
     computeRequiredOctavePackages = drvs: let
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5dae694ebd80..d8b99ba35a7c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -36,7 +36,7 @@ let
       })
       else if builtins.isFunction ff then {
         overridePythonAttrs = newArgs: makeOverridablePythonPackage f (overrideWith newArgs);
-        __functor = self: ff;
+        __functor = _self: ff;
       }
       else ff;
 
@@ -5109,7 +5109,7 @@ in {
   meshtastic = callPackage ../development/python-modules/meshtastic { };
 
   meson = toPythonModule ((pkgs.meson.override { python3 = python; }).overrideAttrs
-    (oldAttrs: { # We do not want the setup hook in Python packages because the build is performed differently.
+    (_oldAttrs: { # We do not want the setup hook in Python packages because the build is performed differently.
       setupHook = null;
     }));
 
diff --git a/pkgs/top-level/release-alternatives.nix b/pkgs/top-level/release-alternatives.nix
index 5e309a0129c3..1ca88d6075f5 100644
--- a/pkgs/top-level/release-alternatives.nix
+++ b/pkgs/top-level/release-alternatives.nix
@@ -63,7 +63,7 @@ in
       pkgs = pkgsFun {
         config = { inherit allowUnfree; };
         system = system';
-        overlays = [(self: super: {
+        overlays = [(_self: super: {
           lapack = super.lapack.override {
             lapackProvider = if provider == "mkl64"
                              then super.mkl
diff --git a/pkgs/top-level/release-cross.nix b/pkgs/top-level/release-cross.nix
index 205558d666a1..2daa7aafa040 100644
--- a/pkgs/top-level/release-cross.nix
+++ b/pkgs/top-level/release-cross.nix
@@ -211,5 +211,5 @@ in
     mkBootstrapToolsJob = drv:
       assert lib.elem drv.system supportedSystems;
       hydraJob' (lib.addMetaAttrs { inherit maintainers; } drv);
-  in lib.mapAttrsRecursiveCond (as: !lib.isDerivation as) (name: mkBootstrapToolsJob) tools;
+  in lib.mapAttrsRecursiveCond (as: !lib.isDerivation as) (_name: mkBootstrapToolsJob) tools;
 }
diff --git a/pkgs/top-level/release-haskell.nix b/pkgs/top-level/release-haskell.nix
index 82828a3d611e..5d669e88ec68 100644
--- a/pkgs/top-level/release-haskell.nix
+++ b/pkgs/top-level/release-haskell.nix
@@ -69,7 +69,7 @@ let
       (lib.mapAttrs (
         ghc: jobs:
         lib.filterAttrs (
-          jobName: platforms:
+          jobName: _platforms:
           lib.elem ghc (config."${jobName}" or [])
         ) jobs
       ) compilerPlatforms);
diff --git a/pkgs/top-level/release-lib.nix b/pkgs/top-level/release-lib.nix
index ceae00baec9c..9ae4fe0d56fb 100644
--- a/pkgs/top-level/release-lib.nix
+++ b/pkgs/top-level/release-lib.nix
@@ -143,7 +143,7 @@ rec {
 
   /* Recursively map a (nested) set of derivations to an isomorphic
      set of meta.platforms values. */
-  packagePlatforms = mapAttrs (name: value:
+  packagePlatforms = mapAttrs (_name: value:
       if isDerivation value then
         value.meta.hydraPlatforms
           or (value.meta.platforms or [ "x86_64-linux" ])
diff --git a/pkgs/top-level/release-python.nix b/pkgs/top-level/release-python.nix
index d90be7f3bb4c..fdd156f7fd7c 100644
--- a/pkgs/top-level/release-python.nix
+++ b/pkgs/top-level/release-python.nix
@@ -16,7 +16,7 @@ with import ./release-lib.nix {inherit supportedSystems nixpkgsArgs; };
 with lib;
 
 let
-  packagePython = mapAttrs (name: value:
+  packagePython = mapAttrs (_name: value:
     let res = builtins.tryEval (
       if isDerivation value then
         value.meta.isBuildPythonPackage or []
diff --git a/pkgs/top-level/stage.nix b/pkgs/top-level/stage.nix
index 1945762c50df..f4ec6863e003 100644
--- a/pkgs/top-level/stage.nix
+++ b/pkgs/top-level/stage.nix
@@ -98,7 +98,7 @@ let
       stdenvAdapters = res;
     };
 
-  trivialBuilders = self: super:
+  trivialBuilders = self: _super:
     import ../build-support/trivial-builders.nix {
       inherit lib;
       inherit (self) runtimeShell stdenv stdenvNoCC;
@@ -106,7 +106,7 @@ let
       inherit (self.pkgsBuildHost.xorg) lndir;
     };
 
-  stdenvBootstappingAndPlatforms = self: super: let
+  stdenvBootstappingAndPlatforms = self: _super: let
     withFallback = thisPkgs:
       (if adjacentPackages == null then self else thisPkgs)
       // { recurseForDerivations = false; };
@@ -138,13 +138,13 @@ let
 
   # The old identifiers for cross-compiling. These should eventually be removed,
   # and the packages that rely on them refactored accordingly.
-  platformCompat = self: super: let
+  platformCompat = _self: super: let
     inherit (super.stdenv) buildPlatform hostPlatform targetPlatform;
   in {
     inherit buildPlatform hostPlatform targetPlatform;
   };
 
-  splice = self: super: import ./splice.nix lib self (adjacentPackages != null);
+  splice = self: _super: import ./splice.nix lib self (adjacentPackages != null);
 
   allPackages = self: super:
     let res = import ./all-packages.nix
@@ -167,9 +167,9 @@ let
   # (un-overridden) set of packages, allowing packageOverrides
   # attributes to refer to the original attributes (e.g. "foo =
   # ... pkgs.foo ...").
-  configOverrides = self: super:
+  configOverrides = _self: super:
     lib.optionalAttrs allowCustomOverrides
-      ((config.packageOverrides or (super: {})) super);
+      ((config.packageOverrides or (_super: {})) super);
 
   # Convenience attributes for instantitating package sets. Each of
   # these will instantiate a new version of allPackages. Currently the
@@ -178,19 +178,19 @@ let
   # - pkgsCross.<system> where system is a member of lib.systems.examples
   # - pkgsMusl
   # - pkgsi686Linux
-  otherPackageSets = self: super: {
+  otherPackageSets = self: _super: {
     # This maps each entry in lib.systems.examples to its own package
     # set. Each of these will contain all packages cross compiled for
     # that target system. For instance, pkgsCross.raspberryPi.hello,
     # will refer to the "hello" package built for the ARM6-based
     # Raspberry Pi.
-    pkgsCross = lib.mapAttrs (n: crossSystem:
+    pkgsCross = lib.mapAttrs (_n: crossSystem:
                               nixpkgsFun { inherit crossSystem; })
                               lib.systems.examples;
 
     pkgsLLVM = nixpkgsFun {
       overlays = [
-        (self': super': {
+        (_self': super': {
           pkgsLLVM = super';
         })
       ] ++ overlays;
@@ -207,7 +207,7 @@ let
     # default GNU libc on Linux systems. Non-Linux systems are not
     # supported.
     pkgsMusl = if stdenv.hostPlatform.isLinux then nixpkgsFun {
-      overlays = [ (self': super': {
+      overlays = [ (_self': super': {
         pkgsMusl = super';
       })] ++ overlays;
       ${if stdenv.hostPlatform == stdenv.buildPlatform
@@ -219,7 +219,7 @@ let
     # All packages built for i686 Linux.
     # Used by wine, firefox with debugging version of Flash, ...
     pkgsi686Linux = if stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isx86 then nixpkgsFun {
-      overlays = [ (self': super': {
+      overlays = [ (_self': super': {
         pkgsi686Linux = super';
       })] ++ overlays;
       ${if stdenv.hostPlatform == stdenv.buildPlatform
@@ -250,7 +250,7 @@ let
     # Fully static packages.
     # Currently uses Musl on Linux (couldn’t get static glibc to work).
     pkgsStatic = nixpkgsFun ({
-      overlays = [ (self': super': {
+      overlays = [ (_self': super': {
         pkgsStatic = super';
       })] ++ overlays;
     } // lib.optionalAttrs stdenv.hostPlatform.isLinux {
@@ -266,7 +266,7 @@ let
   # The complete chain of package set builders, applied from top to bottom.
   # stdenvOverlays must be last as it brings package forward from the
   # previous bootstrapping phases which have already been overlayed.
-  toFix = lib.foldl' (lib.flip lib.extends) (self: {}) ([
+  toFix = lib.foldl' (lib.flip lib.extends) (_self: {}) ([
     stdenvBootstappingAndPlatforms
     platformCompat
     stdenvAdapters
