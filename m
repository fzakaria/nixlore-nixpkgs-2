From: "Ivan Trubach" <mr.trubach@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] go_1_21: fix cross-compiling other packages
Date: Thu, 21 Sep 2023 14:36:32 +0000
Message-ID: <256505.patch.d52a043ca1bc@nixpkgs.nixlore.dev>
In-Reply-To: <256505@nixpkgs.nixlore.dev>
References: <256505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256505/commits/d52a043ca1bc212c006c343125fa98dc4babe11d
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Switch to distpack missed the fact that GOOS/GOARCH was set to
targetPlatform instead of hostPlatform so Go package used in
buildGoModule was built for the wrong platform (in this case,
build = host since we need to run Go on the build platform, but
host ≠ target when cross-compiling).

This change refactors build process for go1.21 to expose GOOS/GOARCH via
passhtru set to targetPlatform for compatiblity (since that’s what other
Go versions do), and build for hostPlatform as expected.

In addition to that, Go is a cross-compiler, that is, targetPlatform is
not relevant as it can build for any supported platform out-of-the-box,
and release builds are statically linked and do not require Cgo or C/C++
toolchain in general. Before this change, Go builds embedded C toolchain
reference for the targetPlatform (via {CC,CXX}_FOR_TARGET environment
variable). Now we expect that dependent packages configure CC/CXX for
their target platform (this should already be handled automatically when
using stdenv.mkDerivation and therefore buildGoModule).
---
 pkgs/development/compilers/go/1.21.nix | 100 ++++++++++++++-----------
 1 file changed, 55 insertions(+), 45 deletions(-)

diff --git a/pkgs/development/compilers/go/1.21.nix b/pkgs/development/compilers/go/1.21.nix
index 6fca091f24d2..d5155942d22e 100644
--- a/pkgs/development/compilers/go/1.21.nix
+++ b/pkgs/development/compilers/go/1.21.nix
@@ -9,16 +9,13 @@
 , xcbuild
 , mailcap
 , buildPackages
-, pkgsBuildTarget
-, threadsCross
 , testers
 , skopeo
 , buildGo121Module
 }:
 
 let
-  useGccGoBootstrap = stdenv.buildPlatform.isMusl;
-  goBootstrap = if useGccGoBootstrap then buildPackages.gccgo12 else buildPackages.callPackage ./bootstrap121.nix { };
+  goBootstrap = buildPackages.callPackage ./bootstrap121.nix { };
 
   skopeoTest = skopeo.override { buildGoModule = buildGo121Module; };
 
@@ -38,11 +35,12 @@ let
     "x86_64" = "amd64";
   }.${platform.parsed.cpu.name} or (throw "Unsupported system: ${platform.parsed.cpu.name}");
 
-  # We need a target compiler which is still runnable at build time,
-  # to handle the cross-building case where build != host == target
-  targetCC = pkgsBuildTarget.targetPackages.stdenv.cc;
-
-  isCross = stdenv.buildPlatform != stdenv.targetPlatform;
+  buildGOOS = stdenv.buildPlatform.parsed.kernel.name;
+  buildGOARCH = goarch stdenv.buildPlatform;
+  hostGOOS = stdenv.hostPlatform.parsed.kernel.name;
+  hostGOARCH = goarch stdenv.hostPlatform;
+  targetGOOS = stdenv.targetPlatform.parsed.kernel.name;
+  targetGOARCH = goarch stdenv.targetPlatform;
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "go";
@@ -54,16 +52,9 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   strictDeps = true;
-  buildInputs = [ ]
-    ++ lib.optionals stdenv.isLinux [ stdenv.cc.libc.out ]
-    ++ lib.optionals (stdenv.hostPlatform.libc == "glibc") [ stdenv.cc.libc.static ];
 
   depsTargetTargetPropagated = lib.optionals stdenv.targetPlatform.isDarwin [ Foundation Security xcbuild ];
 
-  depsBuildTarget = lib.optional isCross targetCC;
-
-  depsTargetTarget = lib.optional stdenv.targetPlatform.isWindows threadsCross.package;
-
   patches = [
     (substituteAll {
       src = ./iana-etc-1.17.patch;
@@ -85,30 +76,42 @@ stdenv.mkDerivation (finalAttrs: {
     ./go_no_vendor_checks-1.21.patch
   ];
 
-  GOOS = stdenv.targetPlatform.parsed.kernel.name;
-  GOARCH = goarch stdenv.targetPlatform;
-  # GOHOSTOS/GOHOSTARCH must match the building system, not the host system.
-  GOHOSTOS = stdenv.buildPlatform.parsed.kernel.name;
-  GOHOSTARCH = goarch stdenv.buildPlatform;
-
-  # {CC,CXX}_FOR_TARGET must be only set for cross compilation case as go expect those
-  # to be different from CC/CXX
-  CC_FOR_TARGET =
-    if isCross then
-      "${targetCC}/bin/${targetCC.targetPrefix}cc"
-    else
-      null;
-  CXX_FOR_TARGET =
-    if isCross then
-      "${targetCC}/bin/${targetCC.targetPrefix}c++"
-    else
-      null;
-
+  # Go release builds are statically linked so we don’t need to patch
+  # interpreter or library paths.
+  dontPatchELF = true;
+  # Scripts in GOROOT are not used by the toolchain and in most cases are used
+  # during Go toolchain development to generate source code (e.g. for syscalls).
+  dontPatchShebangs = true;
+  # While this may be useful, make.bash builds releases with -trimpath, so there
+  # should be no references to $TMPDIR, and this spams build log with error
+  # messages like:
+  #   patchelf: wrong ELF type
+  #   patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
+  noAuditTmpdir = true;
+
+  # Build configuration. Note that these variables are shadowed by passthru
+  # attributes on the final package, so they are only used when building Go.
+  #
+  # The following variables are omitted and defaults are used:
+  # • For GOARCH=amd64: GOAMD64 defaults to "v1".
+  # • For GOARCH=mips{,le}: GOMIPS defaults to "hardfloat".
+  # • For GOARCH=mips64{,le}: GOMIPS64 defaults to "hardfloat".
+  # • For GOARCH=ppc64{,le}: GOPPC64 defaults to "power8".
+  # • For GOARCH=wasm: GOWASM defaults to empty list.
+  #
+  # See `go help environment` for more information.
+  GOOS = hostGOOS;
+  GOARCH = hostGOARCH;
   GOARM = toString (lib.intersectLists [ (stdenv.hostPlatform.parsed.cpu.version or "") ] [ "5" "6" "7" ]);
   GO386 = "softfloat"; # from Arch: don't assume sse2 on i686
-  CGO_ENABLED = 1;
 
-  GOROOT_BOOTSTRAP = if useGccGoBootstrap then goBootstrap else "${goBootstrap}/share/go";
+  # NB starting with Go 1.21, the toolchain binaries are statically linked pure
+  # Go programs, with no references to glibc, and so they should work fine on
+  # musl buildPlatform.
+  #
+  # Note that GOROOT_FINAL is not embedded in the output for release builds. See
+  # https://go.dev/issue/62047
+  GOROOT_BOOTSTRAP = "${goBootstrap}/share/go";
 
   # Note that we use distpack to avoid moving around cross-compiled binaries.
   # The paths are slightly different when buildPlatform != hostPlatform and
@@ -117,14 +120,11 @@ stdenv.mkDerivation (finalAttrs: {
   buildPhase = ''
     runHook preBuild
     export GOCACHE=$TMPDIR/go-cache
-    # this is compiled into the binary
-    export GOROOT_FINAL=$out/share/go
-
-    ${lib.optionalString isCross ''
-    # Independent from host/target, CC should produce code for the building system.
-    # We only set it when cross-compiling.
-    export CC=${buildPackages.stdenv.cc}/bin/cc
-    ''}
+
+    # Do not confuse Go build system with environment variables from
+    # stdenv.mkDerivation.
+    unset {CC,CXX}{,_FOR_TARGET}
+
     ulimit -a
 
     pushd src
@@ -153,6 +153,16 @@ stdenv.mkDerivation (finalAttrs: {
         version = "go${finalAttrs.version}";
       };
     };
+
+    # Exposed for compatibility with other packages that use these variables to
+    # find Go names for the platform.
+    GOOS = targetGOOS;
+    GOARCH = targetGOARCH;
+    GOHOSTOS = buildGOOS;
+    GOHOSTARCH = buildGOARCH;
+    # buildGoModule uses this to check whether Cgo should be enabled.
+    # Go release builds do not need Cgo or C compiler.
+    CGO_ENABLED = 1;
   };
 
   meta = with lib; {
