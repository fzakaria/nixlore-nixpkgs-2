From: "Audrey Dutcher" <rhelmot@emotionlabs.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 047/100] um um um kernel works loader works
Date: Tue, 12 Sep 2023 18:29:38 +0000
Message-ID: <254801.patch.a8aae78e5d56@nixpkgs.nixlore.dev>
In-Reply-To: <254801@nixpkgs.nixlore.dev>
References: <254801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254801/commits/a8aae78e5d56513f5fbc61c0f765c9ee45aace47
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/default.nix     |  5 +-
 .../compilers/llvm/12/compiler-rt/default.nix |  2 +
 .../llvm/12/compiler-rt/freebsd-i386.patch    | 21 ++++++++
 .../compilers/llvm/16/compiler-rt/default.nix |  2 +
 .../llvm/16/compiler-rt/freebsd-i386.patch    | 21 ++++++++
 .../compilers/llvm/17/compiler-rt/default.nix |  2 +
 .../llvm/17/compiler-rt/freebsd-i386.patch    | 21 ++++++++
 .../compilers/llvm/17/libcxx/default.nix      |  4 +-
 .../os-specific/bsd/freebsd/bmake-minimal.nix | 11 ++--
 pkgs/os-specific/bsd/freebsd/btxld.nix        |  4 ++
 pkgs/os-specific/bsd/freebsd/default.nix      | 15 ++++--
 pkgs/os-specific/bsd/freebsd/libc.nix         | 14 +++++
 .../bsd/freebsd/make-derivation.nix           |  2 +-
 pkgs/os-specific/bsd/freebsd/makefs.nix       | 15 ++++++
 pkgs/os-specific/bsd/freebsd/mkimg.nix        |  6 +++
 .../freebsd14/bmake-no-compiler-rt.patch      | 11 ++++
 .../patches/freebsd14/stand-libs32.patch      | 10 ++++
 pkgs/os-specific/bsd/freebsd/stand-efi.nix    | 52 +++++++++++++++++++
 pkgs/os-specific/bsd/freebsd/stand.nix        | 37 +++++++++++++
 pkgs/os-specific/bsd/freebsd/sys.nix          |  6 ++-
 pkgs/os-specific/bsd/freebsd/vtfontcvt.nix    |  5 ++
 pkgs/top-level/all-packages.nix               |  2 +-
 22 files changed, 254 insertions(+), 14 deletions(-)
 create mode 100644 pkgs/development/compilers/llvm/12/compiler-rt/freebsd-i386.patch
 create mode 100644 pkgs/development/compilers/llvm/16/compiler-rt/freebsd-i386.patch
 create mode 100644 pkgs/development/compilers/llvm/17/compiler-rt/freebsd-i386.patch
 create mode 100644 pkgs/os-specific/bsd/freebsd/btxld.nix
 create mode 100644 pkgs/os-specific/bsd/freebsd/makefs.nix
 create mode 100644 pkgs/os-specific/bsd/freebsd/mkimg.nix
 create mode 100644 pkgs/os-specific/bsd/freebsd/patches/freebsd14/bmake-no-compiler-rt.patch
 create mode 100644 pkgs/os-specific/bsd/freebsd/patches/freebsd14/stand-libs32.patch
 create mode 100644 pkgs/os-specific/bsd/freebsd/stand-efi.nix
 create mode 100644 pkgs/os-specific/bsd/freebsd/stand.nix
 create mode 100644 pkgs/os-specific/bsd/freebsd/vtfontcvt.nix

diff --git a/pkgs/applications/editors/vim/default.nix b/pkgs/applications/editors/vim/default.nix
index c5b9a607f20d..a0c053332fd9 100644
--- a/pkgs/applications/editors/vim/default.nix
+++ b/pkgs/applications/editors/vim/default.nix
@@ -19,7 +19,8 @@ stdenv.mkDerivation {
 
   nativeBuildInputs = [ gettext pkg-config ];
   buildInputs = [ ncurses bash gawk ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [ Carbon Cocoa ];
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [ Carbon Cocoa ]
+  ;
 
   strictDeps = true;
 
@@ -31,12 +32,12 @@ stdenv.mkDerivation {
     "--with-tlib=ncurses"
     "vim_cv_terminfo=yes"
     "vim_cv_tgetent=zero" # it does on native anyway
-    "vim_cv_timer_create=yes"
     "vim_cv_tty_group=tty"
     "vim_cv_tty_mode=0660"
     "vim_cv_getcwd_broken=no"
     "vim_cv_stat_ignores_slash=yes"
     "vim_cv_memmove_handles_overlap=yes"
+    "vim_cv_timer_create=${if stdenv.hostPlatform.isFreeBSD then "no" else "yes"}"
   ];
 
   # which.sh is used to for vim's own shebang patching, so make it find
diff --git a/pkgs/development/compilers/llvm/12/compiler-rt/default.nix b/pkgs/development/compilers/llvm/12/compiler-rt/default.nix
index 9362ee8d1147..a99ce7bc6bd7 100644
--- a/pkgs/development/compilers/llvm/12/compiler-rt/default.nix
+++ b/pkgs/development/compilers/llvm/12/compiler-rt/default.nix
@@ -72,6 +72,8 @@ stdenv.mkDerivation {
     ../../common/compiler-rt/armv6-mcr-dmb.patch
     ../../common/compiler-rt/armv6-sync-ops-no-thumb.patch
     ../../common/compiler-rt/armv6-no-ldrexd-strexd.patch
+  ] ++ lib.optionals stdenv.hostPlatform.isFreeBSD [
+    ./freebsd-i386.patch
   ];
 
   # TSAN requires XPC on Darwin, which we have no public/free source files for. We can depend on the Apple frameworks
diff --git a/pkgs/development/compilers/llvm/12/compiler-rt/freebsd-i386.patch b/pkgs/development/compilers/llvm/12/compiler-rt/freebsd-i386.patch
new file mode 100644
index 000000000000..0a221750552a
--- /dev/null
+++ b/pkgs/development/compilers/llvm/12/compiler-rt/freebsd-i386.patch
@@ -0,0 +1,21 @@
+--- a/lib/builtins/fp_lib.h	1969-12-31 16:00:01.000000000 -0800
++++ b/lib/builtins/fp_lib.h	2023-12-21 23:39:36.066927293 -0800
+@@ -26,18 +26,6 @@
+ #include <stdbool.h>
+ #include <stdint.h>
+ 
+-// x86_64 FreeBSD prior v9.3 define fixed-width types incorrectly in
+-// 32-bit mode.
+-#if defined(__FreeBSD__) && defined(__i386__)
+-#include <sys/param.h>
+-#if __FreeBSD_version < 903000 // v9.3
+-#define uint64_t unsigned long long
+-#define int64_t long long
+-#undef UINT64_C
+-#define UINT64_C(c) (c##ULL)
+-#endif
+-#endif
+-
+ #if defined SINGLE_PRECISION
+ 
+ typedef uint16_t half_rep_t;
diff --git a/pkgs/development/compilers/llvm/16/compiler-rt/default.nix b/pkgs/development/compilers/llvm/16/compiler-rt/default.nix
index 9851ad232d19..e1202f516e6a 100644
--- a/pkgs/development/compilers/llvm/16/compiler-rt/default.nix
+++ b/pkgs/development/compilers/llvm/16/compiler-rt/default.nix
@@ -102,6 +102,8 @@ stdenv.mkDerivation {
     # disable an optimized implementation of asan checks that fails on bsd/gcc and compiles incorrectly on bsd/clang
     # See: https://github.com/llvm/llvm-project/issues/57086
     ./asan-offset.patch
+  ] ++ lib.optionals stdenv.hostPlatform.isFreeBSD [
+    ./freebsd-i386.patch
   ];
 
   # TSAN requires XPC on Darwin, which we have no public/free source files for. We can depend on the Apple frameworks
diff --git a/pkgs/development/compilers/llvm/16/compiler-rt/freebsd-i386.patch b/pkgs/development/compilers/llvm/16/compiler-rt/freebsd-i386.patch
new file mode 100644
index 000000000000..0a221750552a
--- /dev/null
+++ b/pkgs/development/compilers/llvm/16/compiler-rt/freebsd-i386.patch
@@ -0,0 +1,21 @@
+--- a/lib/builtins/fp_lib.h	1969-12-31 16:00:01.000000000 -0800
++++ b/lib/builtins/fp_lib.h	2023-12-21 23:39:36.066927293 -0800
+@@ -26,18 +26,6 @@
+ #include <stdbool.h>
+ #include <stdint.h>
+ 
+-// x86_64 FreeBSD prior v9.3 define fixed-width types incorrectly in
+-// 32-bit mode.
+-#if defined(__FreeBSD__) && defined(__i386__)
+-#include <sys/param.h>
+-#if __FreeBSD_version < 903000 // v9.3
+-#define uint64_t unsigned long long
+-#define int64_t long long
+-#undef UINT64_C
+-#define UINT64_C(c) (c##ULL)
+-#endif
+-#endif
+-
+ #if defined SINGLE_PRECISION
+ 
+ typedef uint16_t half_rep_t;
diff --git a/pkgs/development/compilers/llvm/17/compiler-rt/default.nix b/pkgs/development/compilers/llvm/17/compiler-rt/default.nix
index 808df140e772..74444a7d6336 100644
--- a/pkgs/development/compilers/llvm/17/compiler-rt/default.nix
+++ b/pkgs/development/compilers/llvm/17/compiler-rt/default.nix
@@ -98,6 +98,8 @@ stdenv.mkDerivation {
     ../../common/compiler-rt/darwin-plistbuddy-workaround.patch
     # See: https://github.com/NixOS/nixpkgs/pull/194634#discussion_r999829893
     # ../../common/compiler-rt/armv7l-15.patch
+  ] ++ lib.optionals stdenv.hostPlatform.isFreeBSD [
+    ./freebsd-i386.patch
   ];
 
   # TSAN requires XPC on Darwin, which we have no public/free source files for. We can depend on the Apple frameworks
diff --git a/pkgs/development/compilers/llvm/17/compiler-rt/freebsd-i386.patch b/pkgs/development/compilers/llvm/17/compiler-rt/freebsd-i386.patch
new file mode 100644
index 000000000000..0a221750552a
--- /dev/null
+++ b/pkgs/development/compilers/llvm/17/compiler-rt/freebsd-i386.patch
@@ -0,0 +1,21 @@
+--- a/lib/builtins/fp_lib.h	1969-12-31 16:00:01.000000000 -0800
++++ b/lib/builtins/fp_lib.h	2023-12-21 23:39:36.066927293 -0800
+@@ -26,18 +26,6 @@
+ #include <stdbool.h>
+ #include <stdint.h>
+ 
+-// x86_64 FreeBSD prior v9.3 define fixed-width types incorrectly in
+-// 32-bit mode.
+-#if defined(__FreeBSD__) && defined(__i386__)
+-#include <sys/param.h>
+-#if __FreeBSD_version < 903000 // v9.3
+-#define uint64_t unsigned long long
+-#define int64_t long long
+-#undef UINT64_C
+-#define UINT64_C(c) (c##ULL)
+-#endif
+-#endif
+-
+ #if defined SINGLE_PRECISION
+ 
+ typedef uint16_t half_rep_t;
diff --git a/pkgs/development/compilers/llvm/17/libcxx/default.nix b/pkgs/development/compilers/llvm/17/libcxx/default.nix
index 7b9996641663..65fde49769b8 100644
--- a/pkgs/development/compilers/llvm/17/libcxx/default.nix
+++ b/pkgs/development/compilers/llvm/17/libcxx/default.nix
@@ -1,8 +1,8 @@
 { lib, stdenv, llvm_meta
 , monorepoSrc, runCommand
 , cmake, ninja, python3, fixDarwinDylibNames, version
-, cxxabi ? if stdenv.hostPlatform.isFreeBSD then libcxxrt else libcxxabi
-, libcxxabi, libcxxrt, libunwind
+, cxxabi ? libcxxabi
+, libcxxabi, libunwind
 , enableShared ? !stdenv.hostPlatform.isStatic
 
 # If headersOnly is true, the resulting package would only include the headers.
diff --git a/pkgs/os-specific/bsd/freebsd/bmake-minimal.nix b/pkgs/os-specific/bsd/freebsd/bmake-minimal.nix
index ef4934171c08..7cdf36c25da5 100644
--- a/pkgs/os-specific/bsd/freebsd/bmake-minimal.nix
+++ b/pkgs/os-specific/bsd/freebsd/bmake-minimal.nix
@@ -1,6 +1,8 @@
-{ lib, stdenv, mkDerivation, bsdSetupHook, freebsdSetupHook, ... }:
+{ lib, stdenv, mkDerivation, bsdSetupHook, freebsdSetupHook, patchesRoot, ... }:
 mkDerivation {
   path = "contrib/bmake";
+  extraPaths = [ "share/mk" ]
+    ++ lib.optional (!stdenv.hostPlatform.isFreeBSD) "tools/build/mk";
 
   buildInputs = [];
   nativeBuildInputs = [ bsdSetupHook freebsdSetupHook ];
@@ -9,6 +11,10 @@ mkDerivation {
 
   makeFlags = [];
 
+  patches = [
+    /${patchesRoot}/bmake-no-compiler-rt.patch
+  ];
+
   postPatch = ''
     patchShebangs configure
     # make needs this to pick up our sys make files
@@ -84,7 +90,4 @@ mkDerivation {
       substituteInPlace "$out/share/mk/$m" --replace '../../../share/mk' '../mk.orig'
     done
   '';
-
-  extraPaths = [ "share/mk" ]
-    ++ lib.optional (!stdenv.hostPlatform.isFreeBSD) "tools/build/mk";
 }
diff --git a/pkgs/os-specific/bsd/freebsd/btxld.nix b/pkgs/os-specific/bsd/freebsd/btxld.nix
new file mode 100644
index 000000000000..479704790f17
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/btxld.nix
@@ -0,0 +1,4 @@
+{ mkDerivation, ... }:
+mkDerivation {
+  path = "usr.sbin/btxld";
+}
diff --git a/pkgs/os-specific/bsd/freebsd/default.nix b/pkgs/os-specific/bsd/freebsd/default.nix
index 25367dbb8a0e..c0da5db2e114 100644
--- a/pkgs/os-specific/bsd/freebsd/default.nix
+++ b/pkgs/os-specific/bsd/freebsd/default.nix
@@ -1,7 +1,7 @@
-{ stdenv, llvmPackages, lib, newScope, buildPackages, pkgsHostHost, makeSetupHook, substituteAll, runtimeShell, ... }:
+{ stdenv, lib, newScope, buildPackages, pkgsHostHost, makeSetupHook, substituteAll, runtimeShell, ... }:
 lib.makeScope newScope (self: with self; {
-  stdenv = if stdenv.cc.isClang then stdenv else llvmPackages.stdenv;
-  #inherit stdenv;
+  inherit stdenv;
+  #stdenv = if stdenv.cc.isClang then stdenv else llvmPackages.stdenv;
   compatIsNeeded = !self.stdenv.hostPlatform.isFreeBSD;
 
   # build a self which is parameterized with whatever the targeted version is
@@ -89,7 +89,16 @@ lib.makeScope newScope (self: with self; {
   libsbuf = callPackage ./libsbuf.nix {};
   file2c = callPackage ./file2c.nix {};
   bintrans = callPackage ./bintrans.nix {};
+  vtfontcvt = callPackage ./vtfontcvt.nix {};
+  btxld = callPackage ./btxld.nix {};
+  mkimg = callPackage ./mkimg.nix {};
+  makefs = callPackage ./makefs.nix {};
+  librt = callPackage ./librt.nix {};
 
   # kernel
   sys = callPackage ./sys.nix {};
+
+  # bootloader
+  stand = callPackage ./stand.nix {};
+  stand-efi = callPackage ./stand-efi.nix {};
 })
diff --git a/pkgs/os-specific/bsd/freebsd/libc.nix b/pkgs/os-specific/bsd/freebsd/libc.nix
index c54ca30c1cde..982795f009f6 100644
--- a/pkgs/os-specific/bsd/freebsd/libc.nix
+++ b/pkgs/os-specific/bsd/freebsd/libc.nix
@@ -57,6 +57,8 @@ mkDerivation rec {
     "lib/ncurses"
     "contrib/ncurses"
     "lib/Makefile.inc"
+  ] ++ lib.optionals (stdenv.hostPlatform.isx86_32) [
+    "lib/libssp_nonshared"
   ];
 
   patches = [
@@ -114,6 +116,11 @@ mkDerivation rec {
 
   NO_FSCHG = "yes";
 
+  preBuild = lib.optionalString (stdenv.hostPlatform.isx86_32) ''
+    make -C $BSDSRCDIR/lib/libssp_nonshared $makeFlags
+    make -C $BSDSRCDIR/lib/libssp_nonshared $makeFlags install
+  '';
+
   postInstall = ''
     pushd ${include}
     find . -type d -exec mkdir -p $out/\{} \;
@@ -166,10 +173,17 @@ mkDerivation rec {
     make -C $BSDSRCDIR/lib/libcrypt $makeFlags
     make -C $BSDSRCDIR/lib/libcrypt $makeFlags install
 
+  '' + lib.optionalString stdenv.hostPlatform.isx86_32 ''
+    $CC -c $BSDSRCDIR/contrib/llvm-project/compiler-rt/lib/builtins/udivdi3.c -o $BSDSRCDIR/contrib/llvm-project/compiler-rt/lib/builtins/udivdi3.o
+    ORIG_NIX_LDFLAGS="$NIX_LDFLAGS"
+    NIX_LDFLAGS+=" $BSDSRCDIR/contrib/llvm-project/compiler-rt/lib/builtins/udivdi3.o"
+  '' + ''
     make -C $BSDSRCDIR/libexec/rtld-elf $makeFlags
     make -C $BSDSRCDIR/libexec/rtld-elf $makeFlags install
     rm -f $out/libexec/ld-elf.so.1
     mv $out/bin/ld-elf.so.1 $out/libexec
+  '' + lib.optionalString stdenv.hostPlatform.isx86_32 ''
+    NIX_LDFLAGS="$ORIG_NIX_LDFLAGS"
   '' + lib.optionalString (stdenv.buildPlatform.isFreeBSD) ''
     make -C $BSDSRCDIR/lib/ncurses/tinfo $makeFlags
     make -C $BSDSRCDIR/lib/ncurses/tinfo $makeFlags install
diff --git a/pkgs/os-specific/bsd/freebsd/make-derivation.nix b/pkgs/os-specific/bsd/freebsd/make-derivation.nix
index a5118a15cc39..575697d6e252 100644
--- a/pkgs/os-specific/bsd/freebsd/make-derivation.nix
+++ b/pkgs/os-specific/bsd/freebsd/make-derivation.nix
@@ -1,4 +1,4 @@
-{ lib, crossLibcStdenv, stdenv, hostVersion, buildPackages, buildFreebsd, hostArchBsd, compatIfNeeded, filterSource, overrideCC, ... }:
+{ lib, crossLibcStdenv, stdenv, hostVersion, buildPackages, buildFreebsd, hostArchBsd, compatIfNeeded, filterSource, ... }:
 lib.makeOverridable (attrs: let
   #crossLibcStdenv' = crossLibcStdenv // {
   #  cc = crossLibcStdenv.cc.override {
diff --git a/pkgs/os-specific/bsd/freebsd/makefs.nix b/pkgs/os-specific/bsd/freebsd/makefs.nix
new file mode 100644
index 000000000000..3bff218f0207
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/makefs.nix
@@ -0,0 +1,15 @@
+{ mkDerivation, libnetbsd, compatIfNeeded, libsbuf, ... }:
+mkDerivation {
+  path = "usr.sbin/makefs";
+  extraPaths = [
+    "stand/libsa"
+    "sys/cddl/boot"
+    "sys/ufs/ffs"
+    "sbin/newfs_msdos"
+    "contrib/mtree"
+    "contrib/mknod"
+    "sys/fs/cd9660"
+  ];
+  buildInputs = compatIfNeeded ++ [libnetbsd libsbuf];
+  MK_TESTS = "no";
+}
diff --git a/pkgs/os-specific/bsd/freebsd/mkimg.nix b/pkgs/os-specific/bsd/freebsd/mkimg.nix
new file mode 100644
index 000000000000..ef6fcd6191dc
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/mkimg.nix
@@ -0,0 +1,6 @@
+{ mkDerivation, ... }:
+mkDerivation {
+  path = "usr.bin/mkimg";
+  extraPaths = ["sys/sys/disk"];
+  MK_TESTS = "no";
+}
diff --git a/pkgs/os-specific/bsd/freebsd/patches/freebsd14/bmake-no-compiler-rt.patch b/pkgs/os-specific/bsd/freebsd/patches/freebsd14/bmake-no-compiler-rt.patch
new file mode 100644
index 000000000000..f43d87c01e54
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/patches/freebsd14/bmake-no-compiler-rt.patch
@@ -0,0 +1,11 @@
+--- a/share/mk/src.libnames.mk	2023-12-21 23:56:50.767042385 -0800
++++ b/share/mk/src.libnames.mk	2023-12-21 23:56:39.671089506 -0800
+@@ -392,7 +392,7 @@
+ _DP_ztest=	geom m nvpair umem zpool pthread avl zfs_core spl zutil zfs uutil icp
+ # The libc dependencies are not strictly needed but are defined to make the
+ # assert happy.
+-_DP_c=		compiler_rt
++_DP_c=		
+ # Use libssp_nonshared only on i386 and power*.  Other archs emit direct calls
+ # to __stack_chk_fail, not __stack_chk_fail_local provided by libssp_nonshared.
+ .if ${MK_SSP} != "no" && \
diff --git a/pkgs/os-specific/bsd/freebsd/patches/freebsd14/stand-libs32.patch b/pkgs/os-specific/bsd/freebsd/patches/freebsd14/stand-libs32.patch
new file mode 100644
index 000000000000..8255e7714846
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/patches/freebsd14/stand-libs32.patch
@@ -0,0 +1,10 @@
+--- a/stand/defs.mk	2023-12-21 23:12:57.029641477 -0800
++++ b/stand/defs.mk	2023-12-21 23:13:37.089943579 -0800
+@@ -132,6 +132,7 @@
+ # and activate it when DO32 is explicitly defined to be 1.
+ .if ${MACHINE_ARCH} == "amd64" && ${DO32:U0} == 1
+ CFLAGS+=	-m32
++LDFLAGS+=	-L${LIBS32}
+ # LD_FLAGS is passed directly to ${LD}, not via ${CC}:
+ LD_FLAGS+=	-m elf_i386_fbsd
+ AFLAGS+=	--32
diff --git a/pkgs/os-specific/bsd/freebsd/stand-efi.nix b/pkgs/os-specific/bsd/freebsd/stand-efi.nix
new file mode 100644
index 000000000000..001dc3bcf0c6
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/stand-efi.nix
@@ -0,0 +1,52 @@
+{ hostVersion, lib, stdenv, mkDerivation, buildPackages, buildFreebsd, hostArchBsd, ... }:
+mkDerivation {
+  path = "stand/efi";
+  #extraPaths = ["sys" "lib/libc" "contrib/llvm-project/compiler-rt/lib/builtins"];
+  extraPaths = ["."];
+  nativeBuildInputs = [
+    buildPackages.bsdSetupHook buildFreebsd.freebsdSetupHook
+    buildFreebsd.bmakeMinimal
+    buildFreebsd.install buildFreebsd.tsort buildFreebsd.lorder buildPackages.mandoc buildPackages.groff
+    buildFreebsd.vtfontcvt
+  ];
+
+  makeFlags = [
+    "STRIP=-s" # flag to install, not command
+    "MK_MAN=no"
+    "MK_TESTS=no"
+    "OBJCOPY=${lib.getBin buildPackages.binutils-unwrapped}/bin/${buildPackages.binutils-unwrapped.targetPrefix}objcopy"
+  ] ++ lib.optional (!stdenv.hostPlatform.isFreeBSD) "MK_WERROR=no"
+  ++ lib.optionals (true && stdenv.targetPlatform.isx86_64) [
+    "LIBS32=${lib.getLib ((import ../../../.. { crossSystem = {
+      config = "i686-${hostVersion}";
+      useLLVM = true;
+    };}).llvmPackages_16.libunwind.override { enableShared = false; })}/lib"
+  ]
+  ;
+
+  hardeningDisable = [ "stackprotector" ];
+
+  # ???
+  preBuild = ''
+    mkdir $BSDSRCDIR/xinclude
+    ln -s ../include/{string.h,strings.h,xlocale,stdbool.h,uuid.h,assert.h} $BSDSRCDIR/xinclude
+    touch $BSDSRCDIR/xinclude/stdio.h $BSDSRCDIR/xinclude/stdlib.h
+    NIX_CFLAGS_COMPILE+=" -I$BSDSRCDIR/xinclude -I$BSDSRCDIR/sys/sys -I$BSDSRCDIR/sys/${hostArchBsd}/include"
+    export NIX_CFLAGS_COMPILE
+
+    make -C $BSDSRCDIR/stand/libsa $makeFlags
+    make -C $BSDSRCDIR/stand/ficl $makeFlags
+    make -C $BSDSRCDIR/stand/liblua $makeFlags
+  '';
+
+  postPatch = ''
+    sed -E -i -e 's|/bin/pwd|${buildPackages.coreutils}/bin/pwd|' $BSDSRCDIR/stand/defs.mk
+    #sed -E -i -e 's|-e start|-Wl,-e,start|g' $BSDSRCDIR/stand/i386/Makefile.inc $BSDSRCDIR/stand/i386/*/Makefile
+  '';
+
+  postInstall = ''
+    mkdir -p $out/bin/lua
+    cp $BSDSRCDIR/stand/lua/*.lua $out/bin/lua
+    cp -r $BSDSRCDIR/stand/defaults $out/bin/defaults
+  '';
+}
diff --git a/pkgs/os-specific/bsd/freebsd/stand.nix b/pkgs/os-specific/bsd/freebsd/stand.nix
new file mode 100644
index 000000000000..6491b96c24df
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/stand.nix
@@ -0,0 +1,37 @@
+{ hostVersion, lib, stdenv, mkDerivation, buildPackages, buildFreebsd, patchesRoot, ... }:
+mkDerivation {
+  path = "stand";
+  #extraPaths = ["sys" "lib/libc" "contrib/llvm-project/compiler-rt/lib/builtins"];
+  extraPaths = ["."];
+  nativeBuildInputs = [
+    buildPackages.bsdSetupHook buildFreebsd.freebsdSetupHook
+    buildFreebsd.bmakeMinimal
+    buildFreebsd.install buildFreebsd.tsort buildFreebsd.lorder buildPackages.mandoc buildPackages.groff
+    buildFreebsd.vtfontcvt
+    buildFreebsd.btxld
+  ];
+
+  patches = [ /${patchesRoot}/stand-libs32.patch ];
+
+  makeFlags = [
+    "STRIP=-s" # flag to install, not command
+    "MK_MAN=no"
+    "MK_TESTS=no"
+    "OBJCOPY=${lib.getBin buildPackages.binutils-unwrapped}/bin/${buildPackages.binutils-unwrapped.targetPrefix}objcopy"
+  ] ++ lib.optional (!stdenv.hostPlatform.isFreeBSD) "MK_WERROR=no"
+  ++ lib.optionals (true && stdenv.targetPlatform.isx86_64) [
+    "LIBS32=${lib.getLib ((import ../../../.. { crossSystem = {
+      config = "i686-${hostVersion}";
+      useLLVM = true;
+    #};}).llvmPackages_16.libunwind.override { enableShared = false; }).overrideAttrs { NIX_CFLAGS_COMPILE = "-Oz";}}/lib"
+    };}).llvmPackages_16.libunwind.override { enableShared = false; })}/lib"
+  ]
+  ;
+
+  hardeningDisable = [ "stackprotector" ];
+
+  postPatch = ''
+    sed -E -i -e 's|/bin/pwd|${buildPackages.coreutils}/bin/pwd|' $BSDSRCDIR/stand/defs.mk
+    #sed -E -i -e 's|-e start|-Wl,-e,start|g' $BSDSRCDIR/stand/i386/Makefile.inc $BSDSRCDIR/stand/i386/*/Makefile
+  '';
+}
diff --git a/pkgs/os-specific/bsd/freebsd/sys.nix b/pkgs/os-specific/bsd/freebsd/sys.nix
index 56fa631e6ddb..f13f3db295c7 100644
--- a/pkgs/os-specific/bsd/freebsd/sys.nix
+++ b/pkgs/os-specific/bsd/freebsd/sys.nix
@@ -1,6 +1,6 @@
 {mkDerivation, buildPackages, buildFreebsd, hostArchBsd, patchesRoot, ... }:
 mkDerivation (let
-    cfg = "MINIMAL";
+    cfg = "GENERIC";
   in rec {
     path = "sys";
     extraPaths = ["include"];
@@ -35,6 +35,10 @@ mkDerivation (let
     CWARNEXTRA = "-Wno-error=shift-negative-value -Wno-address-of-packed-member";
 
     MK_CTF = "no";
+    hardeningDisable = [
+      "pic"  # generates relocations the linker can't handle
+      "stackprotector"  # generates stack protection for the function generating the stack canary
+    ];
 
     KODIR = "${builtins.placeholder "out"}/kernel";
     KMODDIR = "${builtins.placeholder "out"}/kernel";
diff --git a/pkgs/os-specific/bsd/freebsd/vtfontcvt.nix b/pkgs/os-specific/bsd/freebsd/vtfontcvt.nix
new file mode 100644
index 000000000000..64b51251d878
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/vtfontcvt.nix
@@ -0,0 +1,5 @@
+{ mkDerivation, ... }:
+mkDerivation {
+  path = "usr.bin/vtfontcvt";
+  extraPaths = ["sys/cddl/contrib/opensolaris/common/lz4"];
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0b4941bd17c6..93c3f378cff6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16689,7 +16689,7 @@ with pkgs;
     # assumption is that or any later version is good.
     choose = platform:
       /**/ if platform.isDarwin then 16
-      else if platform.isFreeBSD then 12
+      else if platform.isFreeBSD then 16
       else if platform.isAndroid then 12
       else if platform.isLinux then 16
       else if platform.isWasm then 16
