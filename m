From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 002/100] dunno where all this came from
Date: Tue, 12 Sep 2023 18:28:53 +0000
Message-ID: <254801.patch.e9ac78e0cfa7@nixpkgs.nixlore.dev>
In-Reply-To: <254801@nixpkgs.nixlore.dev>
References: <254801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254801/commits/e9ac78e0cfa7490e9cf5bde7baf307a51c007f40
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/gcc/common/configure-flags.nix  |  9 +-
 .../compilers/gcc/common/dependencies.nix     |  1 +
 .../compilers/rust/print-hashes.sh            |  1 +
 .../development/tools/boost-build/default.nix |  2 +-
 .../tools/misc/binutils/2.38/default.nix      |  4 +-
 .../tools/misc/binutils/default.nix           |  5 +-
 .../development/tools/misc/texinfo/common.nix |  3 +-
 pkgs/stdenv/freebsd/default.nix               | 94 +++++++++++++++++++
 pkgs/stdenv/freebsd/trivial-bootstrap.sh      |  3 +
 pkgs/tools/misc/coreutils/default.nix         |  9 +-
 .../boehmgc-coroutine-sp-fallback.patch       | 11 ++-
 pkgs/top-level/all-packages.nix               |  8 +-
 12 files changed, 134 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/compilers/gcc/common/configure-flags.nix b/pkgs/development/compilers/gcc/common/configure-flags.nix
index cbe38f1127f3..05d68a154d02 100644
--- a/pkgs/development/compilers/gcc/common/configure-flags.nix
+++ b/pkgs/development/compilers/gcc/common/configure-flags.nix
@@ -113,9 +113,12 @@ let
       "--with-mpc=${libmpc}"
     ]
     ++ lib.optionals (!withoutTargetLibc) [
-      (if libcCross == null
-       then "--with-native-system-header-dir=${lib.getDev stdenv.cc.libc}/include"
-       else "--with-native-system-header-dir=${lib.getDev libcCross}${libcCross.incdir or "/include"}")
+      (if libcCross != null
+       then "--with-native-system-header-dir=${lib.getDev libcCross}${libcCross.incdir or "/include"}"
+       else if stdenv.cc.nativeLibc
+       then "--with-native-system-header-dir=${stdenv.cc.nativePrefix}/include"
+       else "--with-native-system-header-dir=${lib.getDev stdenv.cc.libc}/include"
+      )
       # gcc builds for cross-compilers (build != host) or cross-built
       # gcc (host != target) always apply the offset prefix to disentangle
       # target headers from build or host headers:
diff --git a/pkgs/development/compilers/gcc/common/dependencies.nix b/pkgs/development/compilers/gcc/common/dependencies.nix
index a38cdcb9e20f..7c46fd1dcfc7 100644
--- a/pkgs/development/compilers/gcc/common/dependencies.nix
+++ b/pkgs/development/compilers/gcc/common/dependencies.nix
@@ -85,6 +85,7 @@ in
   ++ optionals langJava [ boehmgc zip unzip ]
   ++ optionals javaAwtGtk ([ gtk2 libart_lgpl ] ++ xlibs)
   ++ optionals (langGo && stdenv.hostPlatform.isMusl) [ libucontext ]
+  ++ optionals (stdenv.hostPlatform.isFreeBSD) [ buildPackages.libiconvReal ]
   ;
 
   # threadsCross.package after gcc6 so i assume its okay for 4.8 and 4.9 too
diff --git a/pkgs/development/compilers/rust/print-hashes.sh b/pkgs/development/compilers/rust/print-hashes.sh
index ebf8d900bb3b..54c15406df67 100755
--- a/pkgs/development/compilers/rust/print-hashes.sh
+++ b/pkgs/development/compilers/rust/print-hashes.sh
@@ -19,6 +19,7 @@ PLATFORMS=(
   aarch64-apple-darwin
   powerpc64le-unknown-linux-gnu
   riscv64gc-unknown-linux-gnu
+  x86_64-unknown-freebsd
 )
 BASEURL=https://static.rust-lang.org/dist
 VERSION=${1:-}
diff --git a/pkgs/development/tools/boost-build/default.nix b/pkgs/development/tools/boost-build/default.nix
index 6b485b80ea1c..23aa504c36e6 100644
--- a/pkgs/development/tools/boost-build/default.nix
+++ b/pkgs/development/tools/boost-build/default.nix
@@ -56,7 +56,7 @@ stdenv.mkDerivation {
   installPhase = ''
     runHook preInstall
 
-    ./b2 install --prefix="$out"
+    ./b2 ${if stdenv.cc.isClang then "toolset=clang" else ""} install --prefix="$out"
 
     # older versions of b2 created this symlink,
     # which we want to support building via useBoost.
diff --git a/pkgs/development/tools/misc/binutils/2.38/default.nix b/pkgs/development/tools/misc/binutils/2.38/default.nix
index 1194cbeb2453..0887ab2dac6e 100644
--- a/pkgs/development/tools/misc/binutils/2.38/default.nix
+++ b/pkgs/development/tools/misc/binutils/2.38/default.nix
@@ -155,7 +155,9 @@ stdenv.mkDerivation {
   env.NIX_CFLAGS_COMPILE =
     if hostPlatform.isDarwin
     then "-Wno-string-plus-int -Wno-deprecated-declarations"
-    else "-static-libgcc";
+    else if stdenv.cc.isGNU
+    then "-static-libgcc"
+    else "";
 
   hardeningDisable = [ "format" "pie" ];
 
diff --git a/pkgs/development/tools/misc/binutils/default.nix b/pkgs/development/tools/misc/binutils/default.nix
index fe9ec6a865f9..8e4b0cd7b605 100644
--- a/pkgs/development/tools/misc/binutils/default.nix
+++ b/pkgs/development/tools/misc/binutils/default.nix
@@ -181,7 +181,9 @@ stdenv.mkDerivation (finalAttrs: {
   env.NIX_CFLAGS_COMPILE =
     if hostPlatform.isDarwin
     then "-Wno-string-plus-int -Wno-deprecated-declarations"
-    else "-static-libgcc";
+    else if stdenv.cc.isGNU
+    then "-static-libgcc"
+    else "";
 
   hardeningDisable = [ "format" "pie" ];
 
@@ -225,6 +227,7 @@ stdenv.mkDerivation (finalAttrs: {
   ] ++ (if enableShared
       then [ "--enable-shared" "--disable-static" ]
       else [ "--disable-shared" "--enable-static" ])
+  ++ lib.optionals (hostPlatform == targetPlatform) [ "--datarootdir=$lib/share" ]
   ;
 
   # Fails
diff --git a/pkgs/development/tools/misc/texinfo/common.nix b/pkgs/development/tools/misc/texinfo/common.nix
index d8d63088ee7e..c0efe1c3a62d 100644
--- a/pkgs/development/tools/misc/texinfo/common.nix
+++ b/pkgs/development/tools/misc/texinfo/common.nix
@@ -41,7 +41,8 @@ stdenv.mkDerivation {
 
   # ncurses is required to build `makedoc'
   # this feature is introduced by the ./cross-tools-flags.patch
-  NATIVE_TOOLS_CFLAGS = if crossBuildTools then "-I${getDev buildPackages.ncurses}/include" else null;
+  NATIVE_TOOLS_CFLAGS = lib.optionals crossBuildTools [ "-I${getDev buildPackages.ncurses}/include" ]
+  ++ lib.optionals stdenv.isFreeBSD [ "-I${libintl}/include" ];
   NATIVE_TOOLS_LDFLAGS = if crossBuildTools then "-L${getLib buildPackages.ncurses}/lib" else null;
 
   strictDeps = true;
diff --git a/pkgs/stdenv/freebsd/default.nix b/pkgs/stdenv/freebsd/default.nix
index fb11380692a7..0b245a5385d6 100644
--- a/pkgs/stdenv/freebsd/default.nix
+++ b/pkgs/stdenv/freebsd/default.nix
@@ -264,6 +264,7 @@ in
 
       cc = lib.makeOverridable (import ../../build-support/cc-wrapper) {
         inherit lib;
+        name = "stdenv-freebsd-boot-3-cc-wrapper";
         nativeTools  = true;
         nativePrefix = "/usr";
         nativeLibc   = true;
@@ -277,6 +278,7 @@ in
         bintools = import ../../build-support/bintools-wrapper {
           inherit lib;
           stdenvNoCC = prevStage.stdenv;
+          name = "stdenv-freebsd-boot-3-bintools-wrapper";
           nativeTools  = true;
           nativeLibc   = true;
           propagateDoc = false;
@@ -287,7 +289,99 @@ in
       };
 
       preHook = "export NIX_NO_SELF_RPATH=1";
+
+      overrides = self: super: ({
+        bootstrapTools = prevStage.bootstrapTools;
+        bootstrapStdenv = prevStage.stdenv;
+      });
     };
   })
 
+  (prevStage: {
+    inherit config overlays;
+    stdenv  = import ../generic rec {
+      name = "stdenv-freebsd-boot-4";
+      inherit config;
+
+      inherit (prevStage.stdenv)
+        buildPlatform hostPlatform targetPlatform
+        initialPath shell fetchurlBoot;
+
+      cc = lib.makeOverridable (import ../../build-support/cc-wrapper) {
+        inherit lib;
+        name = "stdenv-freebsd-boot-4-cc-wrapper";
+        nativeTools  = false;
+        nativePrefix = "/usr";
+        nativeLibc   = true;
+        stdenvNoCC = prevStage.stdenv;
+        #buildPackages = {
+        #  inherit (prevStage) bootstrapStdenv;
+        #};
+        cc = prevStage.bootstrapTools;
+        zlib = prevStage.bootstrapTools;
+        isGNU      = false;
+        isClang    = true;
+        coreutils = prevStage.coreutils;
+        gnugrep = prevStage.gnugrep;
+        bintools = import ../../build-support/bintools-wrapper {
+          inherit lib;
+          name = "stdenv-freebsd-boot-4-bintools-wrapper";
+          stdenvNoCC = prevStage.stdenv;
+          nativeTools  = false;
+          nativeLibc   = true;
+          propagateDoc = false;
+          nativePrefix = "/usr";
+          bintools     = prevStage.binutils-unwrapped;
+          coreutils = prevStage.coreutils;
+          gnugrep = prevStage.gnugrep;
+        };
+      };
+
+      preHook = "export NIX_NO_SELF_RPATH=1";
+    };
+  })
+
+  (prevStage: {
+    inherit config overlays;
+    stdenv  = import ../generic {
+      name = "stdenv-freebsd-boot-5";
+      inherit config;
+
+      inherit (prevStage.stdenv)
+        buildPlatform hostPlatform targetPlatform
+        initialPath shell fetchurlBoot;
+
+      cc = prevStage.gcc;
+      #cc = lib.makeOverridable (import ../../build-support/cc-wrapper) {
+      #  inherit lib;
+      #  name = "stdenv-freebsd-boot-5-cc-wrapper";
+      #  nativeTools  = false;
+      #  nativePrefix = "/usr";
+      #  nativeLibc   = true;
+      #  stdenvNoCC = prevStage.stdenv;
+      #  #buildPackages = {
+      #  #  inherit (prevStage) bootstrapStdenv;
+      #  #};
+      #  cc = prevStage.gcc-unwrapped;
+      #  isGNU      = true;
+      #  isClang    = false;
+      #  coreutils = prevStage.coreutils;
+      #  gnugrep = prevStage.gnugrep;
+      #  bintools = import ../../build-support/bintools-wrapper {
+      #    inherit lib;
+      #    name = "stdenv-freebsd-boot-5-bintools-wrapper";
+      #    stdenvNoCC = prevStage.stdenv;
+      #    nativeTools  = false;
+      #    nativeLibc   = true;
+      #    propagateDoc = false;
+      #    nativePrefix = "/usr";
+      #    bintools     = prevStage.binutils-unwrapped;
+      #    coreutils = prevStage.coreutils;
+      #    gnugrep = prevStage.gnugrep;
+      #  };
+      #};
+
+      preHook = "export NIX_NO_SELF_RPATH=1";
+    };
+  })
 ]
diff --git a/pkgs/stdenv/freebsd/trivial-bootstrap.sh b/pkgs/stdenv/freebsd/trivial-bootstrap.sh
index c7819ec0177e..f24e0fe33a76 100644
--- a/pkgs/stdenv/freebsd/trivial-bootstrap.sh
+++ b/pkgs/stdenv/freebsd/trivial-bootstrap.sh
@@ -114,5 +114,8 @@ ln /usr/bin/strip
 ln /usr/bin/cc
 ln /usr/bin/cpp
 ln /usr/bin/c++
+# cc-wrapper misbehaves when wrapping the results of this script
+ln /usr/bin/clang
+ln /usr/bin/clang++
 
 #pkg info -l llvm37 | grep usr/local/bin
diff --git a/pkgs/tools/misc/coreutils/default.nix b/pkgs/tools/misc/coreutils/default.nix
index c1279a69ccf7..347cb86acd9a 100644
--- a/pkgs/tools/misc/coreutils/default.nix
+++ b/pkgs/tools/misc/coreutils/default.nix
@@ -16,7 +16,8 @@
 , minimal ? true
 , withOpenssl ? !minimal, openssl
 , withPrefix ? false
-, singleBinary ? "symlinks" # you can also pass "shebangs" or false
+, singleBinary ? if stdenv.isFreeBSD then false else "symlinks" # you can also pass "shebangs" or false
+, withAutoreconf ? true,
 }:
 
 # Note: this package is used for bootstrapping fetchurl, and thus cannot use
@@ -84,9 +85,9 @@ stdenv.mkDerivation rec {
   outputs = [ "out" "info" ];
   separateDebugInfo = true;
 
-  nativeBuildInputs = [
-    # autoreconfHook is due to patch, normally only needed for cygwin
-    autoreconfHook
+  # autoreconfHook is due to patch, normally only needed for cygwin
+  nativeBuildInputs = optionals withAutoreconf [ autoreconfHook ]
+  ++ [
     perl
     xz.bin
   ]
diff --git a/pkgs/tools/package-management/nix/patches/boehmgc-coroutine-sp-fallback.patch b/pkgs/tools/package-management/nix/patches/boehmgc-coroutine-sp-fallback.patch
index e4e2b3858ad5..a592852b82ad 100644
--- a/pkgs/tools/package-management/nix/patches/boehmgc-coroutine-sp-fallback.patch
+++ b/pkgs/tools/package-management/nix/patches/boehmgc-coroutine-sp-fallback.patch
@@ -11,14 +11,23 @@ index b5d71e62..aed7b0bf 100644
      GC_bool found_me = FALSE;
      size_t nthreads = 0;
      int i;
-@@ -851,6 +853,31 @@ GC_INNER void GC_push_all_stacks(void)
+@@ -851,6 +853,40 @@ GC_INNER void GC_push_all_stacks(void)
            hi = p->altstack + p->altstack_size;
            /* FIXME: Need to scan the normal stack too, but how ? */
            /* FIXME: Assume stack grows down */
 +        } else {
++          #ifdef HAVE_PTHREAD_ATTR_GET_NP
++          if (pthread_attr_init(&pattr) != 0) {
++            ABORT("GC_push_all_stacks: pthread_attr_init failed!");
++          }
++          if (pthread_attr_get_np(p->id, &pattr) != 0) {
++            ABORT("GC_push_all_stacks: pthread_attr_get_np failed!");
++          }
++          #else
 +          if (pthread_getattr_np(p->id, &pattr)) {
 +            ABORT("GC_push_all_stacks: pthread_getattr_np failed!");
 +          }
++          #endif
 +          if (pthread_attr_getstacksize(&pattr, &stack_limit)) {
 +            ABORT("GC_push_all_stacks: pthread_attr_getstacksize failed!");
 +          }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index abaea7d95c31..2c373df29b58 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1200,10 +1200,10 @@ with pkgs;
               fetchurl = stdenv.fetchurlBoot;
               inherit perl;
               xz = buildPackages.xz.override { fetchurl = stdenv.fetchurlBoot; };
-              gmp = null;
+              gmpSupport = false;
               aclSupport = false;
               attrSupport = false;
-              autoreconfHook = null;
+              withAutoreconf = false;
             };
             inherit perl;
           };
@@ -17450,7 +17450,7 @@ with pkgs;
     nativeLibc = stdenv.targetPlatform == stdenv.hostPlatform && stdenv.cc.nativeLibc or false;
     nativePrefix = stdenv.cc.nativePrefix or "";
     noLibc = !self.nativeLibc && (self.libc == null);
-    propagateDoc = if nativeTools then false else stdenv.cc.propagateDoc;
+    propagateDoc = if nativeTools then false else (stdenv.cc ? "man");
 
     isGNU = cc.isGNU or false;
     isClang = cc.isClang or false;
@@ -17471,7 +17471,7 @@ with pkgs;
     nativeTools = stdenv.targetPlatform == stdenv.hostPlatform && stdenv.cc.nativeTools or false;
     nativeLibc = stdenv.targetPlatform == stdenv.hostPlatform && stdenv.cc.nativeLibc or false;
     nativePrefix = stdenv.cc.nativePrefix or "";
-    propagateDoc = if nativeTools then false else stdenv.cc.propagateDoc;
+    propagateDoc = if nativeTools then false else (stdenv.cc ? "man");
     noLibc = !self.nativeLibc && (self.libc == null);
 
     inherit bintools libc;
