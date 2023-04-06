From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] pkgsCross.wasi32.haskell.compiler.{ghcHEAD,ghc961}: new wasm backend
Date: Thu, 06 Apr 2023 14:19:23 +0000
Message-ID: <225000.patch.646856e8c487@nixpkgs.nixlore.dev>
In-Reply-To: <225000@nixpkgs.nixlore.dev>
References: <225000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225000/commits/646856e8c48777345b89c291a9f5d7e72d4282ff
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closes #220835.
---
 .../compilers/emscripten/default.nix          |  7 +++++-
 .../compilers/ghc/common-hadrian.nix          | 22 +++++++++++++------
 pkgs/top-level/all-packages.nix               |  4 ++--
 pkgs/top-level/haskell-packages.nix           | 22 +++++++++++++------
 pkgs/top-level/release-cross.nix              |  2 ++
 pkgs/top-level/release-haskell.nix            | 16 ++++++++++++++
 6 files changed, 56 insertions(+), 17 deletions(-)

diff --git a/pkgs/development/compilers/emscripten/default.nix b/pkgs/development/compilers/emscripten/default.nix
index be7461582303..7575ee833c2a 100644
--- a/pkgs/development/compilers/emscripten/default.nix
+++ b/pkgs/development/compilers/emscripten/default.nix
@@ -123,7 +123,12 @@ stdenv.mkDerivation rec {
     # HACK: Make emscripten look more like a cc-wrapper to GHC
     # when building the javascript backend.
     targetPrefix = "em";
-    bintools = emscripten;
+    bintools = emscripten.overrideAttrs (old: {
+      passthru = old.passthru // {
+        # emscripten wraps LLVM bintools, GHC checks for this fact
+        isLLVM = true;
+      };
+    });
   };
 
   meta = with lib; {
diff --git a/pkgs/development/compilers/ghc/common-hadrian.nix b/pkgs/development/compilers/ghc/common-hadrian.nix
index b90a4934fdba..fb936501dc1d 100644
--- a/pkgs/development/compilers/ghc/common-hadrian.nix
+++ b/pkgs/development/compilers/ghc/common-hadrian.nix
@@ -36,11 +36,15 @@
 , # GHC can be built with system libffi or a bundled one.
   libffi ? null
 
+, # TODO(@sternenseemann): this is ugly as hell
+  libffiAttr ? "libffi"
+
 , useLLVM ? !(stdenv.targetPlatform.isx86
               || stdenv.targetPlatform.isPower
               || stdenv.targetPlatform.isSparc
               || (stdenv.targetPlatform.isAarch64 && stdenv.targetPlatform.isDarwin)
-              || stdenv.targetPlatform.isGhcjs)
+              || stdenv.targetPlatform.isGhcjs
+              || stdenv.targetPlatform.isWasm)
 , # LLVM is conceptually a run-time-only dependency, but for
   # non-x86, we need LLVM to bootstrap later stages, so it becomes a
   # build-time dependency too.
@@ -52,6 +56,7 @@
   enableNativeBignum ? !(lib.meta.availableOn stdenv.hostPlatform gmp
                          && lib.meta.availableOn stdenv.targetPlatform gmp)
                        || stdenv.targetPlatform.isGhcjs
+                       || stdenv.targetPlatform.isWasm
 , gmp
 
 , # If enabled, use -fPIC when compiling static libs.
@@ -62,11 +67,12 @@
 
 , # Whether to build dynamic libs for the standard library (on the target
   # platform). Static libs are always built.
-  enableShared ? with stdenv.targetPlatform; !isWindows && !useiOSPrebuilt && !isStatic && !isGhcjs
+  enableShared ? with stdenv.targetPlatform; !isWindows && !useiOSPrebuilt && !isStatic && !isGhcjs && !isWasm
 
 , # Whether to build terminfo.
   enableTerminfo ? !(stdenv.targetPlatform.isWindows
-                     || stdenv.targetPlatform.isGhcjs)
+                     || stdenv.targetPlatform.isGhcjs
+                     || stdenv.targetPlatform.isWasm)
 
 , # Libdw.c only supports x86_64, i686 and s390x as of 2022-08-04
   enableDwarf ? (stdenv.targetPlatform.isx86 ||
@@ -203,7 +209,7 @@ let
     # https://gitlab.haskell.org/ghc/ghc/-/issues/22081
     ++ lib.optional enableDwarf elfutils
     ++ lib.optional (!enableNativeBignum) gmp
-    ++ lib.optional (platform.libc != "glibc" && !targetPlatform.isWindows && !targetPlatform.isGhcjs) libiconv;
+    ++ lib.optional (platform.libc != "glibc" && !targetPlatform.isWindows && !targetPlatform.isGhcjs && !targetPlatform.isWasm) libiconv;
 
   # TODO(@sternenseemann): is buildTarget LLVM unnecessary?
   # GHC doesn't seem to have {LLC,OPT}_HOST
@@ -226,9 +232,11 @@ let
       then targetCC.bintools
       else targetCC.bintools.bintools;
     # Same goes for strip.
+    # Additionally, if we are using LLVM bintools, they will be always wrapped.
     strip =
       # TODO(@sternenseemann): also use wrapper if linker == "bfd" or "gold"
-      if stdenv.targetPlatform.isAarch64 && stdenv.targetPlatform.isDarwin
+      if (stdenv.targetPlatform.isAarch64 && stdenv.targetPlatform.isDarwin)
+         || targetCC.bintools.isLLVM
       then targetCC.bintools
       else targetCC.bintools.bintools;
   };
@@ -365,8 +373,8 @@ stdenv.mkDerivation ({
     "--with-curses-includes=${ncurses.dev}/include" "--with-curses-libraries=${ncurses.out}/lib"
   ] ++ lib.optionals (libffi != null && !targetPlatform.isGhcjs) [
     "--with-system-libffi"
-    "--with-ffi-includes=${targetPackages.libffi.dev}/include"
-    "--with-ffi-libraries=${targetPackages.libffi.out}/lib"
+    "--with-ffi-includes=${targetPackages.${libffiAttr}.dev}/include"
+    "--with-ffi-libraries=${targetPackages.${libffiAttr}.out}/lib"
   ] ++ lib.optionals (targetPlatform == hostPlatform && !enableNativeBignum) [
     "--with-gmp-includes=${targetPackages.gmp.dev}/include"
     "--with-gmp-libraries=${targetPackages.gmp.out}/lib"
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 238a423bcbe4..f9e69a0b361a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15740,8 +15740,8 @@ with pkgs;
   haskell = callPackage ./haskell-packages.nix { };
 
   haskellPackages = dontRecurseIntoAttrs
-    # JS backend is only available for GHC >= 9.6
-    (if stdenv.hostPlatform.isGhcjs
+    # JS and wasm backends are only available for GHC >= 9.6
+    (if stdenv.hostPlatform.isGhcjs || stdenv.hostPlatform.isWasm
      then haskell.packages.native-bignum.ghc96
      # Prefer native-bignum to avoid linking issues with gmp
      else if stdenv.hostPlatform.isStatic
diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
index 42867afef83d..1f94b80b1c9f 100644
--- a/pkgs/top-level/haskell-packages.nix
+++ b/pkgs/top-level/haskell-packages.nix
@@ -347,7 +347,7 @@ in {
       llvmPackages = pkgs.llvmPackages_12;
     };
     ghc94 = compiler.ghc945;
-    ghc962 = callPackage ../development/compilers/ghc/9.6.2.nix {
+    ghc962 = callPackage ../development/compilers/ghc/9.6.2.nix ({
       bootPkgs =
         # For GHC 9.2 no armv7l bindists are available.
         if stdenv.hostPlatform.isAarch32 then
@@ -366,9 +366,13 @@ in {
       # Support range >= 11 && < 16
       buildTargetLlvmPackages = pkgsBuildTarget.llvmPackages_15;
       llvmPackages = pkgs.llvmPackages_15;
-    };
+    } // pkgs.lib.optionalAttrs stdenv.targetPlatform.isWasm {
+      # Use GHC/tweag's custom libffi for wasm
+      libffi = pkgs.targetPackages.libffi-wasm-ghc;
+      libffiAttr = "libffi-wasm-ghc";
+    });
     ghc96 = compiler.ghc962;
-    ghcHEAD = callPackage ../development/compilers/ghc/head.nix {
+    ghcHEAD = callPackage ../development/compilers/ghc/head.nix ({
       bootPkgs =
         # For GHC 9.2 no armv7l bindists are available.
         if stdenv.hostPlatform.isAarch32 then
@@ -384,10 +388,14 @@ in {
       # https://github.com/xattr/xattr/issues/44 and
       # https://github.com/xattr/xattr/issues/55 are solved.
       inherit (buildPackages.darwin) xattr autoSignDarwinBinariesHook;
-      # 2023-01-15: Support range >= 10 && < 15
-      buildTargetLlvmPackages = pkgsBuildTarget.llvmPackages_14;
-      llvmPackages = pkgs.llvmPackages_14;
-    };
+      # 2023-07-04: Support range >= 10 && < 16
+      buildTargetLlvmPackages = pkgsBuildTarget.llvmPackages_15;
+      llvmPackages = pkgs.llvmPackages_15;
+    } // pkgs.lib.optionalAttrs stdenv.targetPlatform.isWasm {
+      # Use GHC/tweag's custom libffi for wasm
+      libffi = pkgs.targetPackages.libffi-wasm-ghc;
+      libffiAttr = "libffi-wasm-ghc";
+    });
 
     ghcjs = compiler.ghcjs810;
     ghcjs810 = callPackage ../development/compilers/ghcjs/8.10 {
diff --git a/pkgs/top-level/release-cross.nix b/pkgs/top-level/release-cross.nix
index 3c6feba6b812..cd04d31d3e99 100644
--- a/pkgs/top-level/release-cross.nix
+++ b/pkgs/top-level/release-cross.nix
@@ -75,6 +75,8 @@ let
     boehmgc = nativePlatforms;
     hello = nativePlatforms;
     zlib = nativePlatforms;
+    haskellPackages.hello = nativePlatforms;
+    haskell.packages.ghcHEAD.hello = nativePlatforms;
   };
 
   darwinCommon = {
diff --git a/pkgs/top-level/release-haskell.nix b/pkgs/top-level/release-haskell.nix
index 6113dcdb121d..63ff0973445d 100644
--- a/pkgs/top-level/release-haskell.nix
+++ b/pkgs/top-level/release-haskell.nix
@@ -471,6 +471,22 @@ let
               ;
             };
           };
+
+      pkgsCross.wasi32 = {
+        haskellPackages = {
+          inherit (packagePlatforms pkgs.pkgsCross.wasi32.haskellPackages)
+            ghc
+            hello
+          ;
+        };
+
+        haskell.packages.ghcHEAD = {
+          inherit (packagePlatforms pkgs.pkgsCross.wasi32.haskell.packages.ghcHEAD)
+            ghc
+            hello
+          ;
+        };
+      };
     })
     (versionedCompilerJobs {
       # Packages which should be checked on more than the
