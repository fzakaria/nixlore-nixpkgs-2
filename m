From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] haskellPackages.mkDerivation: add support for --enable-relocatable
Date: Fri, 18 Nov 2022 15:10:34 +0000
Message-ID: <201776.patch.fc7c518d2c1a@nixpkgs.nixlore.dev>
In-Reply-To: <201776@nixpkgs.nixlore.dev>
References: <201776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201776/commits/fc7c518d2c1a86931224c29d617f67f51af47156
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/generic-builder.nix       |  9 ++++
 pkgs/test/haskell/default.nix                 |  1 +
 pkgs/test/haskell/pathsModule/default.nix     | 46 +++++++++++++++++++
 .../test/haskell/pathsModule/test-pkg/Main.hs |  6 +++
 .../pathsModule/test-pkg/pathsModule.cabal    | 13 ++++++
 5 files changed, 75 insertions(+)
 create mode 100644 pkgs/test/haskell/pathsModule/default.nix
 create mode 100644 pkgs/test/haskell/pathsModule/test-pkg/Main.hs
 create mode 100644 pkgs/test/haskell/pathsModule/test-pkg/pathsModule.cabal

diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
index bf1f2c387ad9..acdd4b5d3589 100644
--- a/pkgs/development/haskell-modules/generic-builder.nix
+++ b/pkgs/development/haskell-modules/generic-builder.nix
@@ -79,6 +79,7 @@ in
 , enableSeparateBinOutput ? false
 , enableSeparateDataOutput ? false
 , enableSeparateDocOutput ? doHaddock
+, enableRelocatable ? false
 , # Don't fail at configure time if there are multiple versions of the
   # same package in the (recursive) dependencies of the package being
   # built. Will delay failures, if any, to compile time.
@@ -97,6 +98,8 @@ assert editedCabalFile != null -> revision != null;
 assert stdenv.hostPlatform.isWindows -> enableStaticLibraries == false;
 assert stdenv.hostPlatform.isWasm -> enableStaticLibraries == false;
 
+assert enableRelocatable -> !enableSeparateBinOutput && !enableSeparateDataOutput && !enableSeparateDocOutput;
+
 let
 
   inherit (lib) optional optionals optionalString versionOlder versionAtLeast
@@ -194,8 +197,14 @@ let
   defaultConfigureFlags = [
     "--verbose"
     "--prefix=$out"
+  ] ++ (if enableRelocatable then [
+    "--enable-relocatable"
+    "--libdir=\\$prefix/lib/\\$compiler"
+    "--libsubdir=\\$libdir/\\$abi/\\$libname"
+  ] else [
     "--libdir=\\$prefix/lib/\\$compiler"
     "--libsubdir=\\$abi/\\$libname"
+  ]) ++ [
     (optionalString enableSeparateDataOutput "--datadir=$data/share/${ghcNameWithPrefix}")
     (optionalString enableSeparateDocOutput "--docdir=${docdir "$doc"}")
   ] ++ optionals stdenv.hasCC [
diff --git a/pkgs/test/haskell/default.nix b/pkgs/test/haskell/default.nix
index 337d2811c655..f8f01749b744 100644
--- a/pkgs/test/haskell/default.nix
+++ b/pkgs/test/haskell/default.nix
@@ -4,6 +4,7 @@ lib.recurseIntoAttrs {
   shellFor = callPackage ./shellFor { };
   cabalSdist = callPackage ./cabalSdist { };
   documentationTarball = callPackage ./documentationTarball { };
+  pathsModule = lib.recurseIntoAttrs (callPackage ./pathsModule { });
   setBuildTarget = callPackage ./setBuildTarget { };
   writers = callPackage ./writers { };
 }
diff --git a/pkgs/test/haskell/pathsModule/default.nix b/pkgs/test/haskell/pathsModule/default.nix
new file mode 100644
index 000000000000..717066009996
--- /dev/null
+++ b/pkgs/test/haskell/pathsModule/default.nix
@@ -0,0 +1,46 @@
+{ haskell, lib, runCommand }:
+
+let
+  ghcSets = lib.filterAttrs
+    (name: set:
+      !(lib.hasPrefix "ghc92" name) && # TODO: https://github.com/NixOS/nixpkgs/pull/200063
+      !(lib.hasPrefix "ghc94" name) && # TODO
+      !(lib.hasPrefix "ghcHEAD" name) && # TODO
+      set ? ghc && set.ghc ? bootPkgs && !set.ghc.isGhcjs or false
+    )
+    haskell.packages;
+
+  mkPkg = pkgSet: enableRelocatable:
+    haskell.lib.compose.justStaticExecutables (
+      pkgSet.callPackage (
+        { mkDerivation, ghc }:
+        mkDerivation {
+          pname = "pathsModule${lib.optionalString enableRelocatable "-reloc"}-ghc-${ghc.version}";
+          version = "0.0.0.0";
+          src = ./test-pkg;
+          inherit enableRelocatable;
+          license = lib.licenses.mit;
+          doHaddock = false;
+        }
+      ) { }
+    );
+
+  mkTest = pkgSet: relocatable:
+    let
+      testPkg = mkPkg pkgSet relocatable;
+      binPath = "${testPkg}/bin";
+    in
+      runCommand "test-bindir-output-${testPkg.name}" { } (''
+        "${binPath}/pathsModule" | grep "${binPath}"
+      '' + lib.optionalString relocatable ''
+        cp -r ${binPath}/.. reloc
+        ./reloc/bin/pathsModule | grep "$(realpath ./reloc/bin)"
+      '' + ''
+        touch $out
+      '');
+in
+
+lib.mapAttrs (_: set: lib.recurseIntoAttrs {
+  relocatable = mkTest set true;
+  traditional = mkTest set false;
+}) ghcSets
diff --git a/pkgs/test/haskell/pathsModule/test-pkg/Main.hs b/pkgs/test/haskell/pathsModule/test-pkg/Main.hs
new file mode 100644
index 000000000000..cacc45f80ac9
--- /dev/null
+++ b/pkgs/test/haskell/pathsModule/test-pkg/Main.hs
@@ -0,0 +1,6 @@
+module Main where
+
+import Paths_pathsModule
+
+main :: IO ()
+main = getBinDir >>= putStrLn
diff --git a/pkgs/test/haskell/pathsModule/test-pkg/pathsModule.cabal b/pkgs/test/haskell/pathsModule/test-pkg/pathsModule.cabal
new file mode 100644
index 000000000000..6c9792efa97c
--- /dev/null
+++ b/pkgs/test/haskell/pathsModule/test-pkg/pathsModule.cabal
@@ -0,0 +1,13 @@
+cabal-version:      1.22
+name:               pathsModule
+version:            0.0.0.0
+license:            MIT
+author:             sternenseemann
+build-type:         Simple
+
+executable pathsModule
+    main-is:          Main.hs
+    other-modules:    Paths_pathsModule
+    build-depends:    base
+    hs-source-dirs:   .
+    default-language: Haskell2010
