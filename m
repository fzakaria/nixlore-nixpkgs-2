From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 043/100] Tweak libraries to build less pathologically on freebsd side
Date: Tue, 12 Sep 2023 18:29:34 +0000
Message-ID: <254801.patch.722bc1b217e4@nixpkgs.nixlore.dev>
In-Reply-To: <254801@nixpkgs.nixlore.dev>
References: <254801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254801/commits/722bc1b217e4a8f1a99fc054342399d90bd8340c
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/llvm/16/libcxx/default.nix      |  4 +++
 pkgs/development/compilers/rust/binary.nix    |  5 ++--
 pkgs/development/compilers/rust/rustc.nix     |  4 +++
 .../libraries/aws-sdk-cpp/default.nix         |  4 ---
 .../libraries/libcxxrt/default.nix            |  1 +
 pkgs/development/libraries/libuv/default.nix  |  4 +++
 pkgs/os-specific/bsd/freebsd/bin.nix          |  2 +-
 pkgs/os-specific/bsd/freebsd/default.nix      |  2 ++
 pkgs/os-specific/bsd/freebsd/libc.nix         | 25 ++++++++++++-------
 pkgs/os-specific/bsd/freebsd/libexecinfo.nix  |  5 ++--
 pkgs/os-specific/bsd/freebsd/libmemstat.nix   | 11 ++++++++
 pkgs/os-specific/bsd/freebsd/libprocstat.nix  | 11 ++++++++
 pkgs/stdenv/freebsd/default.nix               | 10 +++++---
 .../misc/expect/fix-darwin-clang16.patch      |  6 +++--
 14 files changed, 71 insertions(+), 23 deletions(-)
 create mode 100644 pkgs/os-specific/bsd/freebsd/libmemstat.nix
 create mode 100644 pkgs/os-specific/bsd/freebsd/libprocstat.nix

diff --git a/pkgs/development/compilers/llvm/16/libcxx/default.nix b/pkgs/development/compilers/llvm/16/libcxx/default.nix
index e7a806c10492..1c10d475d878 100644
--- a/pkgs/development/compilers/llvm/16/libcxx/default.nix
+++ b/pkgs/development/compilers/llvm/16/libcxx/default.nix
@@ -99,6 +99,10 @@ stdenv.mkDerivation rec {
   ninjaFlags = lib.optional headersOnly "generate-cxx-headers";
   installTargets = lib.optional headersOnly "install-cxx-headers";
 
+  postInstall = lib.optionalString (!headersOnly && cxxabi.libName == "c++abi") ''
+    ln -s ${lib.getLib cxxabi}/lib/libc++abi.so $out/lib/libc++abi.so
+  '';
+
   passthru = {
     isLLVM = true;
     inherit cxxabi;
diff --git a/pkgs/development/compilers/rust/binary.nix b/pkgs/development/compilers/rust/binary.nix
index 9e320842c1b5..9b3e63488f7f 100644
--- a/pkgs/development/compilers/rust/binary.nix
+++ b/pkgs/development/compilers/rust/binary.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, makeWrapper, wrapRustc, bash, curl, darwin, zlib, libcxxrt
+{ lib, stdenv, makeWrapper, wrapRustc, bash, curl, darwin, zlib, freebsd
 , autoPatchelfHook, gcc
 , version
 , src
@@ -36,7 +36,8 @@ rec {
     nativeBuildInputs = lib.optional (!stdenv.isDarwin) autoPatchelfHook;
     buildInputs = [ bash ]
       ++ lib.optionals (!stdenv.isDarwin) [ gcc.cc.lib zlib ]
-      ++ lib.optionals stdenv.isFreeBSD [ libcxxrt ]
+      # the binaries seem to link against versioned symbols in libcxxrt that are only present when built from the freebsd source tree
+      ++ lib.optionals stdenv.isFreeBSD [ freebsd.libcxxrt ]
       ++ lib.optional stdenv.isDarwin Security;
 
     postPatch = ''
diff --git a/pkgs/development/compilers/rust/rustc.nix b/pkgs/development/compilers/rust/rustc.nix
index 84d4c8220d0a..ec8655fda7db 100644
--- a/pkgs/development/compilers/rust/rustc.nix
+++ b/pkgs/development/compilers/rust/rustc.nix
@@ -5,6 +5,9 @@
 , pkg-config, openssl, xz
 , libiconv
 , which, libffi
+, freebsd
+, libcxx
+, libcxxabi
 , withBundledLLVM ? false
 , enableRustcDev ? true
 , version
@@ -237,6 +240,7 @@ in stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [ openssl ]
     ++ optionals stdenv.isDarwin [ libiconv Security ]
+    ++ optionals stdenv.isFreeBSD (with freebsd; [ libexecinfo libkvm libmemstat libprocstat libdevstat ])
     ++ optional (!withBundledLLVM) llvmShared;
 
   outputs = [ "out" "man" "doc" ];
diff --git a/pkgs/development/libraries/aws-sdk-cpp/default.nix b/pkgs/development/libraries/aws-sdk-cpp/default.nix
index e1b19577f360..e31b42407a6b 100644
--- a/pkgs/development/libraries/aws-sdk-cpp/default.nix
+++ b/pkgs/development/libraries/aws-sdk-cpp/default.nix
@@ -84,10 +84,6 @@ stdenv.mkDerivation rec {
   # propagation is needed for Security.framework to be available when linking
   propagatedBuildInputs = [ aws-crt-cpp ];
 
-  # FreeBSD somehow doesn't make various libraries available at runtime even though it links fine.
-  # This can't be patchelfed because the build process creates binaries and then immediately runs them
-  "NIX_LDFLAGS_${buildPackages.stdenv.cc.suffixSalt}" = lib.optionalString stdenv.isFreeBSD " -rpath ${lib.getLib buildPackages.openssl}/lib -rpath ${lib.getLib buildPackages.zlib}/lib -rpath ${lib.getLib buildPackages.aws-crt-cpp}/lib -laws-crt-cpp";
-
   cmakeFlags = [
     "-DBUILD_DEPS=OFF"
   ] ++ lib.optional (!customMemoryManagement) "-DCUSTOM_MEMORY_MANAGEMENT=0"
diff --git a/pkgs/development/libraries/libcxxrt/default.nix b/pkgs/development/libraries/libcxxrt/default.nix
index db4803752e73..e195693f8f7d 100644
--- a/pkgs/development/libraries/libcxxrt/default.nix
+++ b/pkgs/development/libraries/libcxxrt/default.nix
@@ -21,6 +21,7 @@ stdenv.mkDerivation {
     cp ../src/cxxabi.h $out/include
     cp lib/libcxxrt${stdenv.hostPlatform.extensions.library} $out/lib
     cp lib/libcxxrt${stdenv.hostPlatform.extensions.staticLibrary} $out/lib
+    ln -s $out/lib/libcxxrt${stdenv.hostPlatform.extensions.library} $out/lib/libcxxrt${stdenv.hostPlatform.extensions.library}.1
   '';
 
   passthru = {
diff --git a/pkgs/development/libraries/libuv/default.nix b/pkgs/development/libraries/libuv/default.nix
index 9381f370754c..1282c07ae148 100644
--- a/pkgs/development/libraries/libuv/default.nix
+++ b/pkgs/development/libraries/libuv/default.nix
@@ -73,6 +73,10 @@ stdenv.mkDerivation (finalAttrs: {
       # I observe this test failing with some regularity on ARMv7:
       # https://github.com/libuv/libuv/issues/1871
       "shutdown_close_pipe"
+    ] ++ lib.optionals stdenv.isFreeBSD [
+      # https://github.com/libuv/libuv/issues/4255
+      # Failure occurs outside of nix
+      "fs_event_watch_dir"
     ];
     tdRegexp = lib.concatStringsSep "\\|" toDisable;
     in lib.optionalString (finalAttrs.finalPackage.doCheck) ''
diff --git a/pkgs/os-specific/bsd/freebsd/bin.nix b/pkgs/os-specific/bsd/freebsd/bin.nix
index e0313c8ac999..d9259db675bf 100644
--- a/pkgs/os-specific/bsd/freebsd/bin.nix
+++ b/pkgs/os-specific/bsd/freebsd/bin.nix
@@ -24,7 +24,7 @@ mkDerivation {
   preBuild = lib.optionalString stdenv.cc.isClang ''
     #export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -D_VA_LIST -D_VA_LIST_DECLARED -Dva_list=__builtin_va_list -D_SIZE_T -D_WCHAR_T"
   '' + ''
-    export NIX_CFLAGS_COMPILE="-I$BSDSRCDIR/sys $NIX_CFLAGS_COMPILE -D_WCHAR_T -D_VA_LIST -D_VA_LIST_DECLARED -Dva_list=__builtin_va_list -D_SIZE_T -DIUTF8=0x4000"
+    export NIX_CFLAGS_COMPILE="-I$BSDSRCDIR/sys $NIX_CFLAGS_COMPILE -D_WCHAR_T -D_VA_LIST -D_VA_LIST_DECLARED -Dva_list=__builtin_va_list -D_SIZE_T"
     make -C $BSDSRCDIR/lib/libsm $makeFlags
   '';
 
diff --git a/pkgs/os-specific/bsd/freebsd/default.nix b/pkgs/os-specific/bsd/freebsd/default.nix
index 4f9f98dcb7cd..25367dbb8a0e 100644
--- a/pkgs/os-specific/bsd/freebsd/default.nix
+++ b/pkgs/os-specific/bsd/freebsd/default.nix
@@ -82,6 +82,8 @@ lib.makeScope newScope (self: with self; {
   libedit = callPackage ./libedit.nix {};
   libsm = callPackage ./libsm.nix {};
   libdevstat = callPackage ./libdevstat.nix {};
+  libmemstat = callPackage ./libmemstat.nix {};
+  libprocstat = callPackage ./libprocstat.nix {};
   libexecinfo = callPackage ./libexecinfo.nix {};
   config = callPackage ./config.nix {};
   libsbuf = callPackage ./libsbuf.nix {};
diff --git a/pkgs/os-specific/bsd/freebsd/libc.nix b/pkgs/os-specific/bsd/freebsd/libc.nix
index aaf83e29c688..c54ca30c1cde 100644
--- a/pkgs/os-specific/bsd/freebsd/libc.nix
+++ b/pkgs/os-specific/bsd/freebsd/libc.nix
@@ -46,12 +46,12 @@ mkDerivation rec {
     "sys/crypto/skein"
 
     # libgcc and friends
-    #"lib/libgcc_eh"
-    #"lib/libgcc_s"
-    #"contrib/llvm-project/compiler-rt"
-    #"contrib/llvm-project/libunwind"
+    "lib/libgcc_eh"
+    "lib/libgcc_s"
+    "lib/libcompiler_rt"
+    "contrib/llvm-project/libunwind"
+    "contrib/llvm-project/compiler-rt"
     #"contrib/llvm-project/libcxx"
-    #"lib/libcompiler_rt"
 
     # terminfo
     "lib/ncurses"
@@ -125,10 +125,17 @@ mkDerivation rec {
     find . \( -type f -o -type l \) -exec cp -pr \{} $out/\{} \;
     popd
 
-    #mkdir -p $libgcc/lib
-    libgcc="$out"
-    $CC -nodefaultlibs -lgcc -shared -o $libgcc/lib/libgcc_s.so
-    $AR r $libgcc/lib/libgcc_eh.a
+    mkdir $BSDSRCDIR/lib/libcompiler_rt/i386
+    make -C $BSDSRCDIR/lib/libcompiler_rt $makeFlags
+    make -C $BSDSRCDIR/lib/libcompiler_rt $makeFlags install
+
+    make -C $BSDSRCDIR/lib/libgcc_eh $makeFlags
+    make -C $BSDSRCDIR/lib/libgcc_eh $makeFlags install
+
+    ln -s $BSDSRCDIR/lib/libc/libc.so.7 $BSDSRCDIR/lib/libc/libc.so  # not sure
+    mkdir $BSDSRCDIR/lib/libgcc_s/i386
+    make -C $BSDSRCDIR/lib/libgcc_s $makeFlags
+    make -C $BSDSRCDIR/lib/libgcc_s $makeFlags install
 
     NIX_CFLAGS_COMPILE+=" -B$out/lib"
     NIX_CFLAGS_COMPILE+=" -I$out/include"
diff --git a/pkgs/os-specific/bsd/freebsd/libexecinfo.nix b/pkgs/os-specific/bsd/freebsd/libexecinfo.nix
index d227c5817201..e526acf093d5 100644
--- a/pkgs/os-specific/bsd/freebsd/libexecinfo.nix
+++ b/pkgs/os-specific/bsd/freebsd/libexecinfo.nix
@@ -1,9 +1,10 @@
-{ mkDerivation, lib, stdenv, ...}:
+{ mkDerivation, lib, stdenv, libelf, ...}:
 mkDerivation {
   path = "lib/libexecinfo";
   extraPaths = ["contrib/libexecinfo"];
+  buildInputs = [libelf];
   MK_TESTS = "no";
   preBuild = lib.optionalString stdenv.cc.isClang ''
-    export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -D_VA_LIST -D_VA_LIST_DECLARED -Dva_list=__builtin_va_list"
+    export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -D_VA_LIST -D_VA_LIST_DECLARED -Dva_list=__builtin_va_list -D_WCHAR_T -D_SIZE_T"
   '';
 }
diff --git a/pkgs/os-specific/bsd/freebsd/libmemstat.nix b/pkgs/os-specific/bsd/freebsd/libmemstat.nix
new file mode 100644
index 000000000000..f3514ec7b32c
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/libmemstat.nix
@@ -0,0 +1,11 @@
+{ mkDerivation, stdenv, lib, libkvm, ...}:
+mkDerivation {
+  path = "lib/libmemstat";
+  extraPaths = [];
+  buildInputs = [libkvm];
+  MK_TESTS = "no";
+
+  preBuild = lib.optionalString stdenv.cc.isClang ''
+    export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -D_VA_LIST -D_VA_LIST_DECLARED -Dva_list=__builtin_va_list -D_SIZE_T -D_WCHAR_T"
+  '';
+}
diff --git a/pkgs/os-specific/bsd/freebsd/libprocstat.nix b/pkgs/os-specific/bsd/freebsd/libprocstat.nix
new file mode 100644
index 000000000000..a226bb449552
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/libprocstat.nix
@@ -0,0 +1,11 @@
+{ mkDerivation, stdenv, lib, libkvm, libelf, ...}:
+mkDerivation {
+  path = "lib/libprocstat";
+  extraPaths = ["lib/libc/Versions.def" "sys/contrib/openzfs" "sys/contrib/pcg-c" "sys/opencrypto" "sys/contrib/ck" "sys/crypto"];
+  buildInputs = [libkvm libelf];
+  MK_TESTS = "no";
+
+  preBuild = lib.optionalString stdenv.cc.isClang ''
+    export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -D_VA_LIST -D_VA_LIST_DECLARED -Dva_list=__builtin_va_list -D_SIZE_T -D_WCHAR_T"
+  '';
+}
diff --git a/pkgs/stdenv/freebsd/default.nix b/pkgs/stdenv/freebsd/default.nix
index 9391b0fb3906..b1d4eb88f60a 100644
--- a/pkgs/stdenv/freebsd/default.nix
+++ b/pkgs/stdenv/freebsd/default.nix
@@ -282,6 +282,7 @@ in
         nixSupport = {
           #cc-ldflags = ["-L${lib.getLib prevStage.freebsd.libdl}/lib" "--push-state" "--as-needed" "-lgcc_s" "--pop-state"];
           cc-ldflags = ["-L${lib.getLib prevStage.freebsd.libdl}/lib"];
+          #libcxx-ldflags = ["-rpath" "${lib.getLib prevStage.llvmPackages_16.libcxxabi}/lib"];
         };
         inherit (prevStage.freebsd) libc;
         inherit (prevStage) gnugrep coreutils;
@@ -299,6 +300,7 @@ in
           propagateDoc = false;
           nativeTools = false;
           nativeLibc = false;
+          buildPackages = prevStage.buildPackages;
         };
       });
       overrides = self: super: {
@@ -306,9 +308,11 @@ in
         iconv = prevStage.iconv;
         cacert = prevStage.cacert;
         inherit (prevStage) fetchurl;
-        libcxxrt = self.callPackage ../../development/libraries/libcxxrt {
-          stdenv = self.clangStdenv;
-        };
+        libcxxabi = self.llvmPackages_16.libcxxabi;
+        libcxx = self.llvmPackages_16.libcxx;
+        #libcxxrt = self.callPackage ../../development/libraries/libcxxrt {
+        #  stdenv = prevStage.
+        #};
         clangStdenv = prevStage.overrideCC stdenv prevStage.llvmPackages_16.clang;
         freebsd = super.freebsd.overrideScope (self: super: {
           stdenv = prevStage.overrideCC stdenv prevStage.llvmPackages_16.clang;
diff --git a/pkgs/tools/misc/expect/fix-darwin-clang16.patch b/pkgs/tools/misc/expect/fix-darwin-clang16.patch
index 9454769c99c8..928c8110c9ab 100644
--- a/pkgs/tools/misc/expect/fix-darwin-clang16.patch
+++ b/pkgs/tools/misc/expect/fix-darwin-clang16.patch
@@ -14,14 +14,16 @@ diff -ur a/exp_win.c b/exp_win.c
 diff -ur d/pty_termios.c c/pty_termios.c
 --- d/pty_termios.c	2023-10-10 07:59:23.244452442 -0400
 +++ c/pty_termios.c	2023-10-10 08:00:35.303231582 -0400
-@@ -7,7 +7,13 @@
+@@ -7,7 +7,15 @@
  
  */
  
 -#include <pty.h> /* openpty */
 +/* openpty */
-+#ifdef __APPLE__
++#if defined(__APPLE__)
 +#include <util.h>
++#elif defined(__FreeBSD__)
++#include <termios.h>
 +#else /* pty.h is Linux-specific */
 +#include <pty.h>
 +#endif
