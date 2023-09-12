From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 039/100] I forget what goes here. lots of messing with libraries.
Date: Tue, 12 Sep 2023 18:29:30 +0000
Message-ID: <254801.patch.799d7662baf3@nixpkgs.nixlore.dev>
In-Reply-To: <254801@nixpkgs.nixlore.dev>
References: <254801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254801/commits/799d7662baf310040c3be5b1b21a104c4c153f7c
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../llvm/16/compiler-rt/asan-offset.patch     | 11 ++++++++++
 pkgs/development/compilers/rust/binary.nix    |  3 ++-
 .../libraries/aws-c-common/default.nix        |  3 +++
 .../libraries/aws-c-compression/default.nix   |  3 ++-
 .../libraries/aws-c-io/default.nix            |  4 ++--
 .../libraries/aws-sdk-cpp/default.nix         | 13 ++++++++++--
 .../libraries/aws-sdk-cpp/stdarg.patch        | 10 +++++++++
 .../development/libraries/s2n-tls/default.nix |  5 ++++-
 .../python-modules/psutil/default.nix         |  2 +-
 pkgs/os-specific/bsd/freebsd/bin.nix          |  8 +++----
 pkgs/os-specific/bsd/freebsd/default.nix      |  1 +
 pkgs/os-specific/bsd/freebsd/libcasper.nix    | 11 +++++++---
 pkgs/os-specific/bsd/freebsd/libdevstat.nix   | 10 +++++++++
 pkgs/os-specific/bsd/freebsd/libdl.nix        |  2 +-
 pkgs/os-specific/bsd/freebsd/libedit.nix      |  2 +-
 pkgs/os-specific/bsd/freebsd/libelf.nix       |  2 +-
 pkgs/os-specific/bsd/freebsd/libexecinfo.nix  |  9 ++++++++
 pkgs/os-specific/bsd/freebsd/libjail.nix      |  2 +-
 pkgs/os-specific/bsd/freebsd/libkvm.nix       |  2 +-
 .../bsd/freebsd/libncurses-tinfo.nix          |  2 +-
 pkgs/os-specific/bsd/freebsd/libnv.nix        |  2 +-
 pkgs/os-specific/bsd/freebsd/libsm.nix        |  2 +-
 pkgs/os-specific/bsd/freebsd/libutil.nix      |  2 +-
 pkgs/os-specific/bsd/freebsd/libxo.nix        |  2 +-
 pkgs/os-specific/bsd/freebsd/mtree.nix        |  2 +-
 pkgs/stdenv/freebsd/default.nix               | 21 ++++---------------
 26 files changed, 93 insertions(+), 43 deletions(-)
 create mode 100644 pkgs/development/compilers/llvm/16/compiler-rt/asan-offset.patch
 create mode 100644 pkgs/development/libraries/aws-sdk-cpp/stdarg.patch
 create mode 100644 pkgs/os-specific/bsd/freebsd/libdevstat.nix
 create mode 100644 pkgs/os-specific/bsd/freebsd/libexecinfo.nix

diff --git a/pkgs/development/compilers/llvm/16/compiler-rt/asan-offset.patch b/pkgs/development/compilers/llvm/16/compiler-rt/asan-offset.patch
new file mode 100644
index 000000000000..46afe5c00734
--- /dev/null
+++ b/pkgs/development/compilers/llvm/16/compiler-rt/asan-offset.patch
@@ -0,0 +1,11 @@
+--- a/lib/asan/CMakeLists.txt        2022-06-22 16:46:24.000000000 +0000
++++ b/lib/asan/CMakeLists.txt
+@@ -46,7 +46,7 @@ set(ASAN_STATIC_SOURCES
+   asan_rtl_static.cpp
+   )
+ 
+-if (NOT WIN32 AND NOT APPLE)
++if (LINUX)
+   list(APPEND ASAN_STATIC_SOURCES
+     asan_rtl_x86_64.S
+   )
diff --git a/pkgs/development/compilers/rust/binary.nix b/pkgs/development/compilers/rust/binary.nix
index c546e278e7fa..9e320842c1b5 100644
--- a/pkgs/development/compilers/rust/binary.nix
+++ b/pkgs/development/compilers/rust/binary.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, makeWrapper, wrapRustc, bash, curl, darwin, zlib
+{ lib, stdenv, makeWrapper, wrapRustc, bash, curl, darwin, zlib, libcxxrt
 , autoPatchelfHook, gcc
 , version
 , src
@@ -36,6 +36,7 @@ rec {
     nativeBuildInputs = lib.optional (!stdenv.isDarwin) autoPatchelfHook;
     buildInputs = [ bash ]
       ++ lib.optionals (!stdenv.isDarwin) [ gcc.cc.lib zlib ]
+      ++ lib.optionals stdenv.isFreeBSD [ libcxxrt ]
       ++ lib.optional stdenv.isDarwin Security;
 
     postPatch = ''
diff --git a/pkgs/development/libraries/aws-c-common/default.nix b/pkgs/development/libraries/aws-c-common/default.nix
index 5c3abbc58087..6812a622f869 100644
--- a/pkgs/development/libraries/aws-c-common/default.nix
+++ b/pkgs/development/libraries/aws-c-common/default.nix
@@ -3,6 +3,7 @@
 , fetchFromGitHub
 , cmake
 , nix
+, libexecinfo
 }:
 
 stdenv.mkDerivation rec {
@@ -16,6 +17,8 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-xqNqyVtibR8oSMvl5RTU166FIxcbvGjZJOjJ9j6fU78=";
   };
 
+  propagatedBuildInputs = lib.optionals (stdenv.hostPlatform.isFreeBSD) [libexecinfo];
+
   nativeBuildInputs = [ cmake ];
 
   cmakeFlags = [
diff --git a/pkgs/development/libraries/aws-c-compression/default.nix b/pkgs/development/libraries/aws-c-compression/default.nix
index cc486bc3e6d7..61abf5b9aba1 100644
--- a/pkgs/development/libraries/aws-c-compression/default.nix
+++ b/pkgs/development/libraries/aws-c-compression/default.nix
@@ -3,6 +3,7 @@
 , aws-c-common
 , cmake
 , nix
+, libexecinfo
 }:
 
 stdenv.mkDerivation rec {
@@ -22,7 +23,7 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     aws-c-common
-  ];
+  ] ++ lib.optionals (stdenv.hostPlatform.isFreeBSD) [ libexecinfo ];
 
   cmakeFlags = [
     "-DBUILD_SHARED_LIBS=ON"
diff --git a/pkgs/development/libraries/aws-c-io/default.nix b/pkgs/development/libraries/aws-c-io/default.nix
index abb51d0df417..7637b9c7fe33 100644
--- a/pkgs/development/libraries/aws-c-io/default.nix
+++ b/pkgs/development/libraries/aws-c-io/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchFromGitHub, cmake, aws-c-cal, aws-c-common, nix, s2n-tls, Security }:
+{ lib, stdenv, fetchFromGitHub, cmake, aws-c-cal, aws-c-common, nix, s2n-tls, Security, libexecinfo }:
 
 stdenv.mkDerivation rec {
   pname = "aws-c-io";
@@ -13,7 +13,7 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ cmake ];
 
-  buildInputs = [ aws-c-cal aws-c-common s2n-tls ];
+  buildInputs = [ aws-c-cal aws-c-common s2n-tls ] ++ lib.optionals (stdenv.hostPlatform.isFreeBSD) [ libexecinfo ];
   propagatedBuildInputs = lib.optionals stdenv.hostPlatform.isDarwin [ Security ];
 
   cmakeFlags = [
diff --git a/pkgs/development/libraries/aws-sdk-cpp/default.nix b/pkgs/development/libraries/aws-sdk-cpp/default.nix
index 448139358e65..e1b19577f360 100644
--- a/pkgs/development/libraries/aws-sdk-cpp/default.nix
+++ b/pkgs/development/libraries/aws-sdk-cpp/default.nix
@@ -11,6 +11,7 @@
 , nix
 , arrow-cpp
 , aws-sdk-cpp
+, buildPackages
 , # Allow building a limited set of APIs, e.g. ["s3" "ec2"].
   apis ? ["*"]
 , # Whether to enable AWS' custom memory management.
@@ -36,6 +37,10 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-IsPDQJo+TZ2noLefroiWl/Jx8fXmrmY73WHNRO41sik=";
   };
 
+  patches = [
+    ./stdarg.patch
+  ];
+
   postPatch = ''
     # Append the dev output to path hints in finding Aws.h to avoid
     # having to pass `AWS_CORE_HEADER_FILE` explicitly to cmake configure
@@ -67,18 +72,22 @@ stdenv.mkDerivation rec {
   # (e.g. libaws-cpp-sdk-s3.so in output "s3").
   outputs = [ "out" "dev" ];
 
-  nativeBuildInputs = [ cmake curl ];
+  nativeBuildInputs = [ cmake curl buildPackages.openssl buildPackages.zlib ];
 
   buildInputs = [
     curl openssl zlib
   ] ++ lib.optionals (stdenv.isDarwin &&
                         ((builtins.elem "text-to-speech" apis) ||
                          (builtins.elem "*" apis)))
-         [ CoreAudio AudioToolbox ];
+                         [ CoreAudio AudioToolbox ];
 
   # propagation is needed for Security.framework to be available when linking
   propagatedBuildInputs = [ aws-crt-cpp ];
 
+  # FreeBSD somehow doesn't make various libraries available at runtime even though it links fine.
+  # This can't be patchelfed because the build process creates binaries and then immediately runs them
+  "NIX_LDFLAGS_${buildPackages.stdenv.cc.suffixSalt}" = lib.optionalString stdenv.isFreeBSD " -rpath ${lib.getLib buildPackages.openssl}/lib -rpath ${lib.getLib buildPackages.zlib}/lib -rpath ${lib.getLib buildPackages.aws-crt-cpp}/lib -laws-crt-cpp";
+
   cmakeFlags = [
     "-DBUILD_DEPS=OFF"
   ] ++ lib.optional (!customMemoryManagement) "-DCUSTOM_MEMORY_MANAGEMENT=0"
diff --git a/pkgs/development/libraries/aws-sdk-cpp/stdarg.patch b/pkgs/development/libraries/aws-sdk-cpp/stdarg.patch
new file mode 100644
index 000000000000..1be75448dc61
--- /dev/null
+++ b/pkgs/development/libraries/aws-sdk-cpp/stdarg.patch
@@ -0,0 +1,10 @@
+--- a/src/aws-cpp-sdk-core/include/aws/core/utils/logging/CRTLogSystem.h	2023-12-15 12:56:26.355017000 -0700
++++ b/src/aws-cpp-sdk-core/include/aws/core/utils/logging/CRTLogSystem.h	2023-12-15 12:56:44.747547000 -0700
+@@ -9,6 +9,7 @@
+ #include <aws/core/utils/logging/LogLevel.h>
+ #include <aws/common/logging.h>
+ 
++#include <cstdarg>
+ #include <atomic>
+ 
+ namespace Aws
diff --git a/pkgs/development/libraries/s2n-tls/default.nix b/pkgs/development/libraries/s2n-tls/default.nix
index 6c6fa1d6be95..132f3d303810 100644
--- a/pkgs/development/libraries/s2n-tls/default.nix
+++ b/pkgs/development/libraries/s2n-tls/default.nix
@@ -4,6 +4,7 @@
 , cmake
 , openssl
 , nix
+, libexecinfo
 }:
 
 stdenv.mkDerivation rec {
@@ -21,7 +22,9 @@ stdenv.mkDerivation rec {
 
   outputs = [ "out" "dev" ];
 
-  buildInputs = [ openssl ]; # s2n-config has find_dependency(LibCrypto).
+  buildInputs = [ openssl ] # s2n-config has find_dependency(LibCrypto).
+  ++ lib.optionals (stdenv.hostPlatform.isFreeBSD) [libexecinfo]
+  ;
 
   cmakeFlags = [
     "-DBUILD_SHARED_LIBS=ON"
diff --git a/pkgs/development/python-modules/psutil/default.nix b/pkgs/development/python-modules/psutil/default.nix
index 27e9399a2c34..0b0178ecbdb3 100644
--- a/pkgs/development/python-modules/psutil/default.nix
+++ b/pkgs/development/python-modules/psutil/default.nix
@@ -31,7 +31,7 @@ buildPythonPackage rec {
     ] ++ lib.optionals stdenv.isDarwin [
       IOKit
     ] ++ lib.optionals stdenv.isFreeBSD [
-      freebsd.libdevstat
+      freebsd.libdevstat freebsd.libkvm
     ];
 
   nativeCheckInputs = [
diff --git a/pkgs/os-specific/bsd/freebsd/bin.nix b/pkgs/os-specific/bsd/freebsd/bin.nix
index 784eede85dbe..e0313c8ac999 100644
--- a/pkgs/os-specific/bsd/freebsd/bin.nix
+++ b/pkgs/os-specific/bsd/freebsd/bin.nix
@@ -1,9 +1,9 @@
-{ libc, mkDerivation, buildPackages, buildFreebsd, libjail, libmd, libnetbsd, libcapsicum, libcasper, libelf, libxo, libncurses-tinfo, libedit, lib, stdenv, ...}:
+{ libc, mkDerivation, buildPackages, buildFreebsd, libjail, libmd, libnetbsd, libcapsicum, libcasper, libelf, libxo, libncurses-tinfo, libedit, lib, stdenv, libkvm, ...}:
 mkDerivation {
   pname = "bins";
   path = "bin";
   extraPaths = [/*"sbin" "usr.bin" "usr.sbin"*/ "sys/conf" "sys/sys/param.h" "contrib/sendmail" "contrib/tcsh" "usr.bin/printf" "lib/libsm"];
-  buildInputs = [libjail libmd libnetbsd libcapsicum libcasper libelf libxo libncurses-tinfo libedit libc]; # ??? why libc
+  buildInputs = [libjail libmd libnetbsd libcapsicum libcasper libelf libxo libncurses-tinfo libedit libkvm];
   nativeBuildInputs = [
     buildPackages.bsdSetupHook buildFreebsd.freebsdSetupHook
     buildFreebsd.bmakeMinimal  # TODO bmake??
@@ -22,9 +22,9 @@ mkDerivation {
   '';
 
   preBuild = lib.optionalString stdenv.cc.isClang ''
-    #export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -D_VA_LIST_DECLARED -D_SIZE_T -D_WCHAR_T"
+    #export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -D_VA_LIST -D_VA_LIST_DECLARED -Dva_list=__builtin_va_list -D_SIZE_T -D_WCHAR_T"
   '' + ''
-    export NIX_CFLAGS_COMPILE="-I$BSDSRCDIR/sys $NIX_CFLAGS_COMPILE"
+    export NIX_CFLAGS_COMPILE="-I$BSDSRCDIR/sys $NIX_CFLAGS_COMPILE -D_WCHAR_T -D_VA_LIST -D_VA_LIST_DECLARED -Dva_list=__builtin_va_list -D_SIZE_T -DIUTF8=0x4000"
     make -C $BSDSRCDIR/lib/libsm $makeFlags
   '';
 
diff --git a/pkgs/os-specific/bsd/freebsd/default.nix b/pkgs/os-specific/bsd/freebsd/default.nix
index e2e017c64a3c..7ae2a4b94225 100644
--- a/pkgs/os-specific/bsd/freebsd/default.nix
+++ b/pkgs/os-specific/bsd/freebsd/default.nix
@@ -73,4 +73,5 @@ lib.makeScope newScope (self: with self; {
   libedit = callPackage ./libedit.nix {};
   libsm = callPackage ./libsm.nix {};
   libdevstat = callPackage ./libdevstat.nix {};
+  libexecinfo = callPackage ./libexecinfo.nix {};
 })
diff --git a/pkgs/os-specific/bsd/freebsd/libcasper.nix b/pkgs/os-specific/bsd/freebsd/libcasper.nix
index 4c6a79a42b37..f6b085306229 100644
--- a/pkgs/os-specific/bsd/freebsd/libcasper.nix
+++ b/pkgs/os-specific/bsd/freebsd/libcasper.nix
@@ -1,7 +1,7 @@
-{ lib, stdenv, mkDerivation, libc, libnv, ...}:
+{ lib, stdenv, mkDerivation, libnv, ...}:
 mkDerivation {
-  path = "lib/libcasper";
-  extraPaths = ["lib/Makefile.inc"];
+  path = "lib/libcasper/libcasper";
+  extraPaths = ["lib/Makefile.inc" "lib/libcasper"];
   buildInputs = [libnv];
 
   MK_TESTS = "no";
@@ -10,4 +10,9 @@ mkDerivation {
     "STRIP=-s" # flag to install, not command
     "CFLAGS=-DWITH_CASPER"
   ] ++ lib.optional (!stdenv.hostPlatform.isFreeBSD) "MK_WERROR=no";
+
+  postInstall = ''
+    make -C $BSDSRCDIR/lib/libcasper/services $makeFlags CFLAGS="-DWITH_CASPER -I$out/include"
+    make -C $BSDSRCDIR/lib/libcasper/services $makeFlags install
+  '';
 }
diff --git a/pkgs/os-specific/bsd/freebsd/libdevstat.nix b/pkgs/os-specific/bsd/freebsd/libdevstat.nix
new file mode 100644
index 000000000000..65abdd823600
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/libdevstat.nix
@@ -0,0 +1,10 @@
+{ mkDerivation, lib, stdenv, libkvm, ...}:
+mkDerivation {
+  path = "lib/libdevstat";
+  extraPaths = [];
+  buildInputs = [libkvm];
+  preBuild = lib.optionalString stdenv.cc.isClang ''
+    export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -D_VA_LIST -D_VA_LIST_DECLARED -Dva_list=__builtin_va_list -D_SIZE_T -D_WCHAR_T"
+  '';
+  MK_TESTS = "no";
+}
diff --git a/pkgs/os-specific/bsd/freebsd/libdl.nix b/pkgs/os-specific/bsd/freebsd/libdl.nix
index dcf481752022..1095f67c67ab 100644
--- a/pkgs/os-specific/bsd/freebsd/libdl.nix
+++ b/pkgs/os-specific/bsd/freebsd/libdl.nix
@@ -4,6 +4,6 @@ mkDerivation {
   extraPaths = ["lib/libc" "libexec/rtld-elf"];
   buildInputs = [];
   preBuild = lib.optionalString stdenv.cc.isClang ''
-    export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -D_VA_LIST_DECLARED -D_SIZE_T"
+    export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -D_VA_LIST -D_VA_LIST_DECLARED -Dva_list=__builtin_va_list -D_SIZE_T"
   '';
 }
diff --git a/pkgs/os-specific/bsd/freebsd/libedit.nix b/pkgs/os-specific/bsd/freebsd/libedit.nix
index 3695a93e62a3..6f83c3b4e57f 100644
--- a/pkgs/os-specific/bsd/freebsd/libedit.nix
+++ b/pkgs/os-specific/bsd/freebsd/libedit.nix
@@ -6,6 +6,6 @@ mkDerivation {
   MK_TESTS = "no";
 
   preBuild = lib.optionalString stdenv.cc.isClang ''
-    export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -D_VA_LIST_DECLARED -D_SIZE_T -D_WCHAR_T"
+    export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -D_VA_LIST -D_VA_LIST_DECLARED -Dva_list=__builtin_va_list -D_SIZE_T -D_WCHAR_T"
   '';
 }
diff --git a/pkgs/os-specific/bsd/freebsd/libelf.nix b/pkgs/os-specific/bsd/freebsd/libelf.nix
index 8f61814d2767..37c7ec97be79 100644
--- a/pkgs/os-specific/bsd/freebsd/libelf.nix
+++ b/pkgs/os-specific/bsd/freebsd/libelf.nix
@@ -9,6 +9,6 @@ mkDerivation {
     buildFreebsd.install buildPackages.m4
   ];
   preBuild = lib.optionalString stdenv.cc.isClang ''
-    export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -D_VA_LIST_DECLARED -D_SIZE_T -D_WCHAR_T"
+    export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -D_VA_LIST -D_VA_LIST_DECLARED -Dva_list=__builtin_va_list -D_SIZE_T -D_WCHAR_T"
   '';
 }
diff --git a/pkgs/os-specific/bsd/freebsd/libexecinfo.nix b/pkgs/os-specific/bsd/freebsd/libexecinfo.nix
new file mode 100644
index 000000000000..d227c5817201
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/libexecinfo.nix
@@ -0,0 +1,9 @@
+{ mkDerivation, lib, stdenv, ...}:
+mkDerivation {
+  path = "lib/libexecinfo";
+  extraPaths = ["contrib/libexecinfo"];
+  MK_TESTS = "no";
+  preBuild = lib.optionalString stdenv.cc.isClang ''
+    export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -D_VA_LIST -D_VA_LIST_DECLARED -Dva_list=__builtin_va_list"
+  '';
+}
diff --git a/pkgs/os-specific/bsd/freebsd/libjail.nix b/pkgs/os-specific/bsd/freebsd/libjail.nix
index 249e12356faa..b49111c8ce97 100644
--- a/pkgs/os-specific/bsd/freebsd/libjail.nix
+++ b/pkgs/os-specific/bsd/freebsd/libjail.nix
@@ -3,6 +3,6 @@ mkDerivation {
   path = "lib/libjail";
   MK_TESTS = "no";
   preBuild = lib.optionalString stdenv.cc.isClang ''
-    export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -D_VA_LIST"
+    export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -D_VA_LIST -D_VA_LIST_DECLARED -Dva_list=__builtin_va_list"
   '';
 }
diff --git a/pkgs/os-specific/bsd/freebsd/libkvm.nix b/pkgs/os-specific/bsd/freebsd/libkvm.nix
index 05afbfe9788c..e178b8df84a3 100644
--- a/pkgs/os-specific/bsd/freebsd/libkvm.nix
+++ b/pkgs/os-specific/bsd/freebsd/libkvm.nix
@@ -6,6 +6,6 @@ mkDerivation {
   MK_TESTS = "no";
 
   preBuild = lib.optionalString stdenv.cc.isClang ''
-    export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -D_VA_LIST_DECLARED -D_SIZE_T -D_WCHAR_T"
+    export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -D_VA_LIST -D_VA_LIST_DECLARED -Dva_list=__builtin_va_list -D_SIZE_T -D_WCHAR_T"
   '';
 }
diff --git a/pkgs/os-specific/bsd/freebsd/libncurses-tinfo.nix b/pkgs/os-specific/bsd/freebsd/libncurses-tinfo.nix
index 70c1490cef9c..aa56f68b71d9 100644
--- a/pkgs/os-specific/bsd/freebsd/libncurses-tinfo.nix
+++ b/pkgs/os-specific/bsd/freebsd/libncurses-tinfo.nix
@@ -4,6 +4,6 @@ mkDerivation {
   extraPaths = ["lib/ncurses" "contrib/ncurses" "lib/Makefile.inc"];
   MK_TESTS = "no";
   preBuild = lib.optionalString stdenv.cc.isClang ''
-    export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -D_VA_LIST_DECLARED -D_SIZE_T -D_WCHAR_T"
+    export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -D_VA_LIST -D_VA_LIST_DECLARED -Dva_list=__builtin_va_list -D_SIZE_T -D_WCHAR_T"
   '';
 }
diff --git a/pkgs/os-specific/bsd/freebsd/libnv.nix b/pkgs/os-specific/bsd/freebsd/libnv.nix
index 89aaa729482d..132e811178d5 100644
--- a/pkgs/os-specific/bsd/freebsd/libnv.nix
+++ b/pkgs/os-specific/bsd/freebsd/libnv.nix
@@ -5,6 +5,6 @@ mkDerivation {
   buildInputs = [];
   MK_TESTS = "no";
   preBuild = lib.optionalString stdenv.cc.isClang ''
-    export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -D_VA_LIST_DECLARED -D_SIZE_T -D_WCHAR_T"
+    export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -D_VA_LIST -D_VA_LIST_DECLARED -Dva_list=__builtin_va_list -D_SIZE_T -D_WCHAR_T"
   '';
 }
diff --git a/pkgs/os-specific/bsd/freebsd/libsm.nix b/pkgs/os-specific/bsd/freebsd/libsm.nix
index c5b5c79b8e99..96b177fb4211 100644
--- a/pkgs/os-specific/bsd/freebsd/libsm.nix
+++ b/pkgs/os-specific/bsd/freebsd/libsm.nix
@@ -6,7 +6,7 @@ mkDerivation {
     sed -E -i -e '/^INTERNALLIB.*/d' $BSDSRCDIR/lib/libsm/Makefile
   '';
   preBuild = lib.optionalString stdenv.cc.isClang ''
-    export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -D_VA_LIST_DECLARED -D_SIZE_T -D_WCHAR_T"
+    export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -D_VA_LIST -D_VA_LIST_DECLARED -Dva_list=__builtin_va_list -D_SIZE_T -D_WCHAR_T"
   '';
   MK_TESTS = "no";
 }
diff --git a/pkgs/os-specific/bsd/freebsd/libutil.nix b/pkgs/os-specific/bsd/freebsd/libutil.nix
index cf466567e483..a80e298786b9 100644
--- a/pkgs/os-specific/bsd/freebsd/libutil.nix
+++ b/pkgs/os-specific/bsd/freebsd/libutil.nix
@@ -3,7 +3,7 @@ mkDerivation {
   path = "lib/libutil";
   extraPaths = ["lib/libc/gen"];
   preBuild = lib.optionalString stdenv.cc.isClang ''
-    export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -D_VA_LIST_DECLARED -D_SIZE_T"
+    export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -D_VA_LIST -D_VA_LIST_DECLARED -Dva_list=__builtin_va_list -D_SIZE_T"
   '';
   MK_TESTS = "no";
 }
diff --git a/pkgs/os-specific/bsd/freebsd/libxo.nix b/pkgs/os-specific/bsd/freebsd/libxo.nix
index c4d30b84a45f..7e7a898ccc8e 100644
--- a/pkgs/os-specific/bsd/freebsd/libxo.nix
+++ b/pkgs/os-specific/bsd/freebsd/libxo.nix
@@ -4,6 +4,6 @@ mkDerivation {
   extraPaths = ["contrib/libxo"];
   MK_TESTS = "no";
   preBuild = lib.optionalString stdenv.cc.isClang ''
-    export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -D_VA_LIST_DECLARED -D_SIZE_T -D_WCHAR_T"
+    export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -D_VA_LIST -D_VA_LIST_DECLARED -Dva_list=__builtin_va_list -D_SIZE_T -D_WCHAR_T"
   '';
 }
diff --git a/pkgs/os-specific/bsd/freebsd/mtree.nix b/pkgs/os-specific/bsd/freebsd/mtree.nix
index 474e7b7520f6..38cf209a4fb6 100644
--- a/pkgs/os-specific/bsd/freebsd/mtree.nix
+++ b/pkgs/os-specific/bsd/freebsd/mtree.nix
@@ -14,6 +14,6 @@ mkDerivation {
   preBuild = ''
     export NIX_LDFLAGS="$NIX_LDFLAGS -lmd -lnetbsd ${if compatIsNeeded then "-legacy" else ""} ${if stdenv.isFreeBSD then "-lutil" else ""}"
   '' + lib.optionalString stdenv.cc.isClang ''
-    export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -D_VA_LIST"
+    export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -D_VA_LIST -D_VA_LIST_DECLARED -Dva_list=__builtin_va_list"
   '';
 }
diff --git a/pkgs/stdenv/freebsd/default.nix b/pkgs/stdenv/freebsd/default.nix
index 29e409aec7d0..809996054334 100644
--- a/pkgs/stdenv/freebsd/default.nix
+++ b/pkgs/stdenv/freebsd/default.nix
@@ -305,24 +305,11 @@ in
         curl = prevStage.curl;
         iconv = prevStage.iconv;
         cacert = prevStage.cacert;
-        #bash = prevStage.bash;
         inherit (prevStage) fetchurl;
-        clangStdenv = self.overrideCC self.stdenv (import ../../build-support/cc-wrapper ({
-          inherit lib stdenvNoCC;
-          name = "freebsd-cc-clang";
-          nixSupport = {
-            # NIGHTMARE NIGHTMARE NIGHTMARE
-            cc-ldflags = ["-L${lib.getLib prevStage.freebsd.libdl}/lib" "-L${prevStage.freebsd.libc.libgcc}/lib"  "-L${lib.getLib prevStage.llvmPackages_16.compiler-rt}/lib"];
-          };
-          inherit (prevStage.freebsd) libc;
-          inherit (prevStage) gnugrep coreutils;
-          propagateDoc = false;
-          nativeTools = false;
-          nativeLibc = false;
-          cc = prevStage.llvmPackages_16.clang-unwrapped;
-          isClang = true;
-          bintools = stdenv.cc.bintools;
-        }));
+        libcxxrt = self.callPackage ../../development/libraries/libcxxrt {
+          stdenv = self.clangStdenv;
+        };
+        clangStdenv = prevStage.overrideCC stdenv prevStage.llvmPackages_16.clang;
       };
       preHook = ''
           export NIX_ENFORCE_PURITY="''${NIX_ENFORCE_PURITY-1}"
