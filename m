From: "Audrey Dutcher" <rhelmot@emotionlabs.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 040/100] Revive freebsd kernel
Date: Tue, 12 Sep 2023 18:29:31 +0000
Message-ID: <254801.patch.00810133e90e@nixpkgs.nixlore.dev>
In-Reply-To: <254801@nixpkgs.nixlore.dev>
References: <254801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254801/commits/00810133e90ecd9ffb0503457fe6644b5e0afeee
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/bsd/freebsd/bintrans.nix     |  5 ++
 pkgs/os-specific/bsd/freebsd/compat.nix       |  4 ++
 pkgs/os-specific/bsd/freebsd/config.nix       | 17 +++++
 pkgs/os-specific/bsd/freebsd/default.nix      | 20 +++++-
 pkgs/os-specific/bsd/freebsd/file2c.nix       |  5 ++
 pkgs/os-specific/bsd/freebsd/iconv.nix        |  6 +-
 pkgs/os-specific/bsd/freebsd/libc.nix         | 14 ++--
 pkgs/os-specific/bsd/freebsd/libnv.nix        |  6 +-
 pkgs/os-specific/bsd/freebsd/libsbuf.nix      | 10 +++
 .../sys-no-explicit-intrinsics-dep.patch      | 45 ++++++++++++
 .../sys-no-explicit-intrinsics-dep.patch      | 42 +++++++++++
 .../sys-no-explicit-intrinsics-dep.patch      | 45 ------------
 pkgs/os-specific/bsd/freebsd/sys.nix          | 71 +++++++++++++++++++
 pkgs/stdenv/freebsd/default.nix               |  5 +-
 14 files changed, 237 insertions(+), 58 deletions(-)
 create mode 100644 pkgs/os-specific/bsd/freebsd/bintrans.nix
 create mode 100644 pkgs/os-specific/bsd/freebsd/config.nix
 create mode 100644 pkgs/os-specific/bsd/freebsd/file2c.nix
 create mode 100644 pkgs/os-specific/bsd/freebsd/libsbuf.nix
 create mode 100644 pkgs/os-specific/bsd/freebsd/patches/freebsd13/sys-no-explicit-intrinsics-dep.patch
 create mode 100644 pkgs/os-specific/bsd/freebsd/patches/freebsd14/sys-no-explicit-intrinsics-dep.patch
 delete mode 100644 pkgs/os-specific/bsd/freebsd/sys-no-explicit-intrinsics-dep.patch
 create mode 100644 pkgs/os-specific/bsd/freebsd/sys.nix

diff --git a/pkgs/os-specific/bsd/freebsd/bintrans.nix b/pkgs/os-specific/bsd/freebsd/bintrans.nix
new file mode 100644
index 000000000000..4a3eb4db5f01
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/bintrans.nix
@@ -0,0 +1,5 @@
+{ mkDerivation, ...}:
+mkDerivation {
+  path = "usr.bin/bintrans";
+  MK_TESTS = "no";
+}
diff --git a/pkgs/os-specific/bsd/freebsd/compat.nix b/pkgs/os-specific/bsd/freebsd/compat.nix
index c728ac9e8d00..2219991449c8 100644
--- a/pkgs/os-specific/bsd/freebsd/compat.nix
+++ b/pkgs/os-specific/bsd/freebsd/compat.nix
@@ -87,6 +87,9 @@ mkDerivation {
     "lib/libcapsicum"
     "lib/libcasper"
     "lib/libmd"
+
+    # idk bro
+    "sys/sys/kbio.h"
   ];
 
   patches = [
@@ -129,6 +132,7 @@ mkDerivation {
     "HOST_INCLUDE_ROOT=${lib.getDev stdenv.cc.libc}/include"
   ];
 
+  # TODO rhelmot clean up
   installPhase = ''
     mkdir -p $out/{0,1}-include $out/lib $out/share/man $out/bin $out/include
     cp --no-preserve=mode -r cross-build/include/common/* $out/0-include
diff --git a/pkgs/os-specific/bsd/freebsd/config.nix b/pkgs/os-specific/bsd/freebsd/config.nix
new file mode 100644
index 000000000000..9ead18ab957d
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/config.nix
@@ -0,0 +1,17 @@
+{ mkDerivation, buildFreebsd, buildPackages, compatIfNeeded, libnv, libsbuf, lib, stdenv, ...}:
+mkDerivation {
+  path = "usr.sbin/config";
+  nativeBuildInputs = (with buildPackages; [
+    bsdSetupHook
+    flex byacc mandoc groff
+  ]) ++ (with buildFreebsd; [
+    freebsdSetupHook
+    bmakeMinimal install
+    file2c
+  ]);
+  buildInputs = compatIfNeeded ++ [ libnv libsbuf ];
+  makeFlags = [
+    "STRIP=-s" # flag to install, not command
+    "RELDIR=."
+  ] ++ lib.optional (!stdenv.hostPlatform.isFreeBSD) "MK_WERROR=no";
+}
diff --git a/pkgs/os-specific/bsd/freebsd/default.nix b/pkgs/os-specific/bsd/freebsd/default.nix
index 7ae2a4b94225..4f9f98dcb7cd 100644
--- a/pkgs/os-specific/bsd/freebsd/default.nix
+++ b/pkgs/os-specific/bsd/freebsd/default.nix
@@ -1,6 +1,7 @@
-{ clangStdenv, stdenv, lib, newScope, buildPackages, pkgsHostHost, makeSetupHook, ... }:
+{ stdenv, llvmPackages, lib, newScope, buildPackages, pkgsHostHost, makeSetupHook, substituteAll, runtimeShell, ... }:
 lib.makeScope newScope (self: with self; {
-  stdenv = if stdenv.cc.isClang then stdenv else clangStdenv;
+  stdenv = if stdenv.cc.isClang then stdenv else llvmPackages.stdenv;
+  #inherit stdenv;
   compatIsNeeded = !self.stdenv.hostPlatform.isFreeBSD;
 
   # build a self which is parameterized with whatever the targeted version is
@@ -40,6 +41,13 @@ lib.makeScope newScope (self: with self; {
   boot-install = buildPackages.writeShellScriptBin "boot-install" (install-wrapper + ''
     ${xinstallBootstrap}/bin/xinstall "''${args[@]}"
   '');
+  xargs-j = substituteAll {
+    name = "xargs-j";
+    shell = runtimeShell;
+    src = ../xargs-j.sh;
+    dir = "bin";
+    isExecutable = true;
+  };
 
   # core c/c++ deps
   include = callPackage ./include.nix {};
@@ -48,6 +56,7 @@ lib.makeScope newScope (self: with self; {
   libcxx = callPackage ./libcxx.nix {};
   libcxxrt = callPackage ./libcxxrt.nix {};
 
+  # libs and bins
   bmake = callPackage ./bmake.nix {};
   install = callPackage ./install.nix {};
   mtree = callPackage ./mtree.nix {};
@@ -74,4 +83,11 @@ lib.makeScope newScope (self: with self; {
   libsm = callPackage ./libsm.nix {};
   libdevstat = callPackage ./libdevstat.nix {};
   libexecinfo = callPackage ./libexecinfo.nix {};
+  config = callPackage ./config.nix {};
+  libsbuf = callPackage ./libsbuf.nix {};
+  file2c = callPackage ./file2c.nix {};
+  bintrans = callPackage ./bintrans.nix {};
+
+  # kernel
+  sys = callPackage ./sys.nix {};
 })
diff --git a/pkgs/os-specific/bsd/freebsd/file2c.nix b/pkgs/os-specific/bsd/freebsd/file2c.nix
new file mode 100644
index 000000000000..d31812f7aef0
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/file2c.nix
@@ -0,0 +1,5 @@
+{ mkDerivation, ... }:
+mkDerivation {
+  path = "usr.bin/file2c";
+  MK_TESTS = "no";
+}
diff --git a/pkgs/os-specific/bsd/freebsd/iconv.nix b/pkgs/os-specific/bsd/freebsd/iconv.nix
index 11e9e0d7c7d8..10507fa238de 100644
--- a/pkgs/os-specific/bsd/freebsd/iconv.nix
+++ b/pkgs/os-specific/bsd/freebsd/iconv.nix
@@ -1,5 +1,9 @@
-{ mkDerivation, libc, libcapsicum, libcasper, ...}:
+{ mkDerivation, lib, stdenv, libcapsicum, libcasper, ...}:
 mkDerivation {
   path = "usr.bin/iconv";
   buildInputs = [libcapsicum libcasper];
+
+  preBuild = lib.optionalString stdenv.cc.isClang ''
+    export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -D_VA_LIST -D_VA_LIST_DECLARED -Dva_list=__builtin_va_list -D_SIZE_T -D_WCHAR_T"
+  '';
 }
diff --git a/pkgs/os-specific/bsd/freebsd/libc.nix b/pkgs/os-specific/bsd/freebsd/libc.nix
index 5d26abb8b94d..aaf83e29c688 100644
--- a/pkgs/os-specific/bsd/freebsd/libc.nix
+++ b/pkgs/os-specific/bsd/freebsd/libc.nix
@@ -1,4 +1,4 @@
-{ mkDerivation, csu, include, buildPackages, buildFreebsd, lib, hostVersion, ... }:
+{ stdenv, mkDerivation, csu, include, buildPackages, buildFreebsd, lib, hostVersion, ... }:
 mkDerivation rec {
   isStatic = true;
   pname = "libc";
@@ -125,7 +125,8 @@ mkDerivation rec {
     find . \( -type f -o -type l \) -exec cp -pr \{} $out/\{} \;
     popd
 
-    mkdir -p $libgcc/lib
+    #mkdir -p $libgcc/lib
+    libgcc="$out"
     $CC -nodefaultlibs -lgcc -shared -o $libgcc/lib/libgcc_s.so
     $AR r $libgcc/lib/libgcc_eh.a
 
@@ -158,19 +159,20 @@ mkDerivation rec {
     make -C $BSDSRCDIR/lib/libcrypt $makeFlags
     make -C $BSDSRCDIR/lib/libcrypt $makeFlags install
 
-    make -C $BSDSRCDIR/lib/ncurses/tinfo $makeFlags
-    make -C $BSDSRCDIR/lib/ncurses/tinfo $makeFlags install
-
     make -C $BSDSRCDIR/libexec/rtld-elf $makeFlags
     make -C $BSDSRCDIR/libexec/rtld-elf $makeFlags install
     rm -f $out/libexec/ld-elf.so.1
     mv $out/bin/ld-elf.so.1 $out/libexec
+  '' + lib.optionalString (stdenv.buildPlatform.isFreeBSD) ''
+    make -C $BSDSRCDIR/lib/ncurses/tinfo $makeFlags
+    make -C $BSDSRCDIR/lib/ncurses/tinfo $makeFlags install
   '';
 
+
   meta.platforms = lib.platforms.freebsd;
 
   # definitely a bad idea to enable stack protection on the stack protection initializers
   hardeningDisable = [ "stackprotector" ];
 
-  outputs = ["out" "libgcc"];
+  outputs = ["out"];
 }
diff --git a/pkgs/os-specific/bsd/freebsd/libnv.nix b/pkgs/os-specific/bsd/freebsd/libnv.nix
index 132e811178d5..aa7644b1bd58 100644
--- a/pkgs/os-specific/bsd/freebsd/libnv.nix
+++ b/pkgs/os-specific/bsd/freebsd/libnv.nix
@@ -1,10 +1,10 @@
-{ mkDerivation, stdenv, lib, ...}:
+{ mkDerivation, stdenv, lib, compatIfNeeded, ...}:
 mkDerivation {
   path = "lib/libnv";
   extraPaths = ["sys/contrib/libnv" "sys/sys"];
-  buildInputs = [];
+  buildInputs = compatIfNeeded;
   MK_TESTS = "no";
-  preBuild = lib.optionalString stdenv.cc.isClang ''
+  preBuild = lib.optionalString stdenv.isFreeBSD ''
     export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -D_VA_LIST -D_VA_LIST_DECLARED -Dva_list=__builtin_va_list -D_SIZE_T -D_WCHAR_T"
   '';
 }
diff --git a/pkgs/os-specific/bsd/freebsd/libsbuf.nix b/pkgs/os-specific/bsd/freebsd/libsbuf.nix
new file mode 100644
index 000000000000..59ae1ad2b235
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/libsbuf.nix
@@ -0,0 +1,10 @@
+{ mkDerivation, stdenv, lib, compatIfNeeded, ...}:
+mkDerivation {
+  path = "lib/libsbuf";
+  extraPaths = ["sys/kern"];
+  buildInputs = compatIfNeeded;
+  MK_TESTS = "no";
+  preBuild = lib.optionalString stdenv.isFreeBSD ''
+    export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -D_VA_LIST -D_VA_LIST_DECLARED -Dva_list=__builtin_va_list -D_SIZE_T -D_WCHAR_T"
+  '';
+}
diff --git a/pkgs/os-specific/bsd/freebsd/patches/freebsd13/sys-no-explicit-intrinsics-dep.patch b/pkgs/os-specific/bsd/freebsd/patches/freebsd13/sys-no-explicit-intrinsics-dep.patch
new file mode 100644
index 000000000000..edf44de5bb0d
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/patches/freebsd13/sys-no-explicit-intrinsics-dep.patch
@@ -0,0 +1,45 @@
+diff --git a/sys/modules/aesni/Makefile b/sys/modules/aesni/Makefile
+index cb8c744adde..1c327331890 100644
+--- a/sys/modules/aesni/Makefile
++++ b/sys/modules/aesni/Makefile
+@@ -1,7 +1,6 @@
+ # $FreeBSD$
+ 
+ .PATH: ${SRCTOP}/sys/crypto/aesni
+-.PATH: ${SRCTOP}/contrib/llvm-project/clang/lib/Headers
+ 
+ KMOD=	aesni
+ SRCS=	aesni.c
+@@ -40,8 +39,8 @@ intel_sha256.o: intel_sha256.c
+ aesni_ghash.o: aesni.h
+ aesni_wrap.o: aesni.h
+ aesni_ccm.o: aesni.h
+-intel_sha1.o: sha_sse.h immintrin.h shaintrin.h tmmintrin.h xmmintrin.h
+-intel_sha256.o: sha_sse.h immintrin.h shaintrin.h tmmintrin.h xmmintrin.h
++intel_sha1.o: sha_sse.h
++intel_sha256.o: sha_sse.h
+ 
+ .include <bsd.kmod.mk>
+ 
+diff --git a/sys/modules/blake2/Makefile b/sys/modules/blake2/Makefile
+index e4b3fb9f126..5bfd9c2ae02 100644
+--- a/sys/modules/blake2/Makefile
++++ b/sys/modules/blake2/Makefile
+@@ -3,7 +3,6 @@
+ .PATH:	${SRCTOP}/sys/contrib/libb2
+ .PATH:	${SRCTOP}/sys/crypto/blake2
+ .PATH:	${SRCTOP}/sys/opencrypto
+-.PATH:	${SRCTOP}/contrib/llvm-project/clang/lib/Headers
+ 
+ KMOD	= blake2
+ 
+@@ -64,8 +63,7 @@ ${src:S/.c/.o/}: ${src}
+ 	    -D_MM_MALLOC_H_INCLUDED -Wno-unused-function ${.IMPSRC}
+ 	${CTFCONVERT_CMD}
+ 
+-${src:S/.c/.o/}: intrin.h emmintrin.h tmmintrin.h smmintrin.h immintrin.h \
+-    x86intrin.h ${SRCS:M*.h}
++${src:S/.c/.o/}: ${SRCS:M*.h}
+ .endfor
+ 
+ # FreeBSD-specific sources:
diff --git a/pkgs/os-specific/bsd/freebsd/patches/freebsd14/sys-no-explicit-intrinsics-dep.patch b/pkgs/os-specific/bsd/freebsd/patches/freebsd14/sys-no-explicit-intrinsics-dep.patch
new file mode 100644
index 000000000000..5cf926d4519b
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/patches/freebsd14/sys-no-explicit-intrinsics-dep.patch
@@ -0,0 +1,42 @@
+--- a/sys/modules/aesni/Makefile	2023-12-16 09:19:28.454892154 -0700
++++ b/sys/Modules/aesni/Makefile	2023-12-16 09:19:41.975047684 -0700
+@@ -1,6 +1,5 @@
+ 
+ .PATH: ${SRCTOP}/sys/crypto/aesni
+-.PATH: ${SRCTOP}/contrib/llvm-project/clang/lib/Headers
+ 
+ KMOD=	aesni
+ SRCS=	aesni.c
+@@ -39,8 +38,8 @@
+ aesni_ghash.o: aesni.h
+ aesni_wrap.o: aesni.h
+ aesni_ccm.o: aesni.h
+-intel_sha1.o: sha_sse.h immintrin.h shaintrin.h tmmintrin.h xmmintrin.h
+-intel_sha256.o: sha_sse.h immintrin.h shaintrin.h tmmintrin.h xmmintrin.h
++intel_sha1.o: sha_sse.h
++intel_sha256.o: sha_sse.h
+ 
+ .include <bsd.kmod.mk>
+ 
+diff --git a/sys/modules/blake2/Makefile b/sys/modules/blake2/Makefile
+index e4b3fb9f126..5bfd9c2ae02 100644
+--- a/sys/modules/blake2/Makefile
++++ b/sys/modules/blake2/Makefile
+@@ -3,7 +3,6 @@
+ .PATH:	${SRCTOP}/sys/contrib/libb2
+ .PATH:	${SRCTOP}/sys/crypto/blake2
+ .PATH:	${SRCTOP}/sys/opencrypto
+-.PATH:	${SRCTOP}/contrib/llvm-project/clang/lib/Headers
+ 
+ KMOD	= blake2
+ 
+@@ -64,8 +63,7 @@ ${src:S/.c/.o/}: ${src}
+ 	    -D_MM_MALLOC_H_INCLUDED -Wno-unused-function ${.IMPSRC}
+ 	${CTFCONVERT_CMD}
+ 
+-${src:S/.c/.o/}: intrin.h emmintrin.h tmmintrin.h smmintrin.h immintrin.h \
+-    x86intrin.h ${SRCS:M*.h}
++${src:S/.c/.o/}: ${SRCS:M*.h}
+ .endfor
+ 
+ # FreeBSD-specific sources:
diff --git a/pkgs/os-specific/bsd/freebsd/sys-no-explicit-intrinsics-dep.patch b/pkgs/os-specific/bsd/freebsd/sys-no-explicit-intrinsics-dep.patch
deleted file mode 100644
index edf44de5bb0d..000000000000
--- a/pkgs/os-specific/bsd/freebsd/sys-no-explicit-intrinsics-dep.patch
+++ /dev/null
@@ -1,45 +0,0 @@
-diff --git a/sys/modules/aesni/Makefile b/sys/modules/aesni/Makefile
-index cb8c744adde..1c327331890 100644
---- a/sys/modules/aesni/Makefile
-+++ b/sys/modules/aesni/Makefile
-@@ -1,7 +1,6 @@
- # $FreeBSD$
- 
- .PATH: ${SRCTOP}/sys/crypto/aesni
--.PATH: ${SRCTOP}/contrib/llvm-project/clang/lib/Headers
- 
- KMOD=	aesni
- SRCS=	aesni.c
-@@ -40,8 +39,8 @@ intel_sha256.o: intel_sha256.c
- aesni_ghash.o: aesni.h
- aesni_wrap.o: aesni.h
- aesni_ccm.o: aesni.h
--intel_sha1.o: sha_sse.h immintrin.h shaintrin.h tmmintrin.h xmmintrin.h
--intel_sha256.o: sha_sse.h immintrin.h shaintrin.h tmmintrin.h xmmintrin.h
-+intel_sha1.o: sha_sse.h
-+intel_sha256.o: sha_sse.h
- 
- .include <bsd.kmod.mk>
- 
-diff --git a/sys/modules/blake2/Makefile b/sys/modules/blake2/Makefile
-index e4b3fb9f126..5bfd9c2ae02 100644
---- a/sys/modules/blake2/Makefile
-+++ b/sys/modules/blake2/Makefile
-@@ -3,7 +3,6 @@
- .PATH:	${SRCTOP}/sys/contrib/libb2
- .PATH:	${SRCTOP}/sys/crypto/blake2
- .PATH:	${SRCTOP}/sys/opencrypto
--.PATH:	${SRCTOP}/contrib/llvm-project/clang/lib/Headers
- 
- KMOD	= blake2
- 
-@@ -64,8 +63,7 @@ ${src:S/.c/.o/}: ${src}
- 	    -D_MM_MALLOC_H_INCLUDED -Wno-unused-function ${.IMPSRC}
- 	${CTFCONVERT_CMD}
- 
--${src:S/.c/.o/}: intrin.h emmintrin.h tmmintrin.h smmintrin.h immintrin.h \
--    x86intrin.h ${SRCS:M*.h}
-+${src:S/.c/.o/}: ${SRCS:M*.h}
- .endfor
- 
- # FreeBSD-specific sources:
diff --git a/pkgs/os-specific/bsd/freebsd/sys.nix b/pkgs/os-specific/bsd/freebsd/sys.nix
new file mode 100644
index 000000000000..56fa631e6ddb
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/sys.nix
@@ -0,0 +1,71 @@
+{mkDerivation, buildPackages, buildFreebsd, hostArchBsd, patchesRoot, ... }:
+mkDerivation (let
+    cfg = "MINIMAL";
+  in rec {
+    path = "sys";
+    extraPaths = ["include"];
+
+    nativeBuildInputs = (with buildPackages; [
+      bsdSetupHook
+      mandoc
+      groff
+      gawk
+      #ctfconvert
+    ]) ++ (with buildFreebsd; [
+      freebsdSetupHook
+      bmakeMinimal
+      install
+      config
+      rpcgen
+      file2c
+      bintrans
+      xargs-j
+    ]);
+
+    patches = [
+      ./sys-gnu-date.patch
+      /${patchesRoot}/sys-no-explicit-intrinsics-dep.patch
+    ];
+
+    # --dynamic-linker /red/herring is used when building the kernel.
+    NIX_ENFORCE_PURITY = 0;
+
+    AWK = "${buildPackages.gawk}/bin/awk";
+
+    CWARNEXTRA = "-Wno-error=shift-negative-value -Wno-address-of-packed-member";
+
+    MK_CTF = "no";
+
+    KODIR = "${builtins.placeholder "out"}/kernel";
+    KMODDIR = "${builtins.placeholder "out"}/kernel";
+    DTBDIR = "${builtins.placeholder"out"}/dbt";
+
+    KERN_DEBUGDIR = "${builtins.placeholder "out"}/debug";
+    KERN_DEBUGDIR_KODIR = "${KERN_DEBUGDIR}/kernel";
+    KERN_DEBUGDIR_KMODDIR = "${KERN_DEBUGDIR}/kernel";
+
+    skipIncludesPhase = true;
+
+    configurePhase = ''
+      runHook preConfigure
+
+      for f in conf/kmod.mk contrib/dev/acpica/acpica_prep.sh; do
+        substituteInPlace "$f" --replace 'xargs -J' 'xargs-j '
+      done
+
+      for f in conf/*.mk; do
+        substituteInPlace "$f" --replace 'KERN_DEBUGDIR}''${' 'KERN_DEBUGDIR_'
+      done
+
+      cd ${hostArchBsd}/conf
+      sed -i ${cfg} \
+        -e 's/WITH_CTF=1/WITH_CTF=0/' \
+        -e '/KDTRACE/d'
+      config ${cfg}
+
+      runHook postConfigure
+    '';
+    preBuild = ''
+      cd ../compile/${cfg}
+    '';
+  })
diff --git a/pkgs/stdenv/freebsd/default.nix b/pkgs/stdenv/freebsd/default.nix
index 809996054334..acf9b5e9b4cb 100644
--- a/pkgs/stdenv/freebsd/default.nix
+++ b/pkgs/stdenv/freebsd/default.nix
@@ -235,9 +235,9 @@ in
         bash = prevStage.bash;
         gitMinimal = prevStage.gitMinimal;
         freebsd = super.freebsd.overrideScope (self: super: {
+          stdenv = prevStage.overrideCC stdenv prevStage.llvmPackages_16.clang;
           libdl = prevStage.freebsd.libdl;
         });
-        clangStdenv = prevStage.overrideCC stdenv prevStage.llvmPackages_16.clang;
       };
       preHook = ''
           export NIX_ENFORCE_PURITY="''${NIX_ENFORCE_PURITY-1}"
@@ -310,6 +310,9 @@ in
           stdenv = self.clangStdenv;
         };
         clangStdenv = prevStage.overrideCC stdenv prevStage.llvmPackages_16.clang;
+        freebsd = super.freebsd.overrideScope (self: super: {
+          stdenv = prevStage.overrideCC stdenv prevStage.llvmPackages_16.clang;
+        });
       };
       preHook = ''
           export NIX_ENFORCE_PURITY="''${NIX_ENFORCE_PURITY-1}"
