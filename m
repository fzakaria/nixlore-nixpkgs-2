From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 037/100] Attempt to bully our way into paradise via a three-stage stdenv boot
Date: Tue, 12 Sep 2023 18:29:28 +0000
Message-ID: <254801.patch.c33d3723991b@nixpkgs.nixlore.dev>
In-Reply-To: <254801@nixpkgs.nixlore.dev>
References: <254801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254801/commits/c33d3723991b1daa1047f17f83acc11358b519e1
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/bsd/freebsd/libc.nix         |  8 +++
 pkgs/os-specific/bsd/freebsd/libdl.nix        |  4 +-
 pkgs/os-specific/bsd/freebsd/libedit.nix      |  4 +-
 pkgs/os-specific/bsd/freebsd/libelf.nix       |  4 +-
 pkgs/os-specific/bsd/freebsd/libjail.nix      |  4 +-
 pkgs/os-specific/bsd/freebsd/libkvm.nix       |  4 +-
 .../bsd/freebsd/libncurses-tinfo.nix          |  4 +-
 pkgs/os-specific/bsd/freebsd/libnv.nix        |  4 +-
 pkgs/os-specific/bsd/freebsd/libsm.nix        |  4 +-
 pkgs/os-specific/bsd/freebsd/libutil.nix      |  4 +-
 pkgs/os-specific/bsd/freebsd/libxo.nix        |  4 +-
 pkgs/os-specific/bsd/freebsd/mtree.nix        |  1 +
 pkgs/stdenv/freebsd/default.nix               | 68 ++++++++++++++++++-
 13 files changed, 96 insertions(+), 21 deletions(-)

diff --git a/pkgs/os-specific/bsd/freebsd/libc.nix b/pkgs/os-specific/bsd/freebsd/libc.nix
index 793166c92874..5d26abb8b94d 100644
--- a/pkgs/os-specific/bsd/freebsd/libc.nix
+++ b/pkgs/os-specific/bsd/freebsd/libc.nix
@@ -52,6 +52,11 @@ mkDerivation rec {
     #"contrib/llvm-project/libunwind"
     #"contrib/llvm-project/libcxx"
     #"lib/libcompiler_rt"
+
+    # terminfo
+    "lib/ncurses"
+    "contrib/ncurses"
+    "lib/Makefile.inc"
   ];
 
   patches = [
@@ -153,6 +158,9 @@ mkDerivation rec {
     make -C $BSDSRCDIR/lib/libcrypt $makeFlags
     make -C $BSDSRCDIR/lib/libcrypt $makeFlags install
 
+    make -C $BSDSRCDIR/lib/ncurses/tinfo $makeFlags
+    make -C $BSDSRCDIR/lib/ncurses/tinfo $makeFlags install
+
     make -C $BSDSRCDIR/libexec/rtld-elf $makeFlags
     make -C $BSDSRCDIR/libexec/rtld-elf $makeFlags install
     rm -f $out/libexec/ld-elf.so.1
diff --git a/pkgs/os-specific/bsd/freebsd/libdl.nix b/pkgs/os-specific/bsd/freebsd/libdl.nix
index 571a8e0f4f69..dcf481752022 100644
--- a/pkgs/os-specific/bsd/freebsd/libdl.nix
+++ b/pkgs/os-specific/bsd/freebsd/libdl.nix
@@ -1,9 +1,9 @@
-{ mkDerivation, libc, ...}:
+{ mkDerivation, lib, stdenv, ...}:
 mkDerivation {
   path = "lib/libdl";
   extraPaths = ["lib/libc" "libexec/rtld-elf"];
   buildInputs = [];
-  preBuild = ''
+  preBuild = lib.optionalString stdenv.cc.isClang ''
     export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -D_VA_LIST_DECLARED -D_SIZE_T"
   '';
 }
diff --git a/pkgs/os-specific/bsd/freebsd/libedit.nix b/pkgs/os-specific/bsd/freebsd/libedit.nix
index 77e57fa61908..3695a93e62a3 100644
--- a/pkgs/os-specific/bsd/freebsd/libedit.nix
+++ b/pkgs/os-specific/bsd/freebsd/libedit.nix
@@ -1,11 +1,11 @@
-{ mkDerivation, libncurses-tinfo, ...}:
+{ mkDerivation, libncurses-tinfo, lib, stdenv, ...}:
 mkDerivation {
   path = "lib/libedit";
   extraPaths = ["contrib/libedit"];
   buildInputs = [libncurses-tinfo];
   MK_TESTS = "no";
 
-  preBuild = ''
+  preBuild = lib.optionalString stdenv.cc.isClang ''
     export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -D_VA_LIST_DECLARED -D_SIZE_T -D_WCHAR_T"
   '';
 }
diff --git a/pkgs/os-specific/bsd/freebsd/libelf.nix b/pkgs/os-specific/bsd/freebsd/libelf.nix
index e7c8f4d7b9fe..8f61814d2767 100644
--- a/pkgs/os-specific/bsd/freebsd/libelf.nix
+++ b/pkgs/os-specific/bsd/freebsd/libelf.nix
@@ -1,4 +1,4 @@
-{ mkDerivation, libc, bsdSetupHook, freebsdSetupHook, bmakeMinimal, buildFreebsd, buildPackages, ...}:
+{ mkDerivation, lib, bsdSetupHook, freebsdSetupHook, stdenv, buildFreebsd, buildPackages, ...}:
 mkDerivation {
   path = "lib/libelf";
   extraPaths = ["lib/libc" "contrib/elftoolchain" "sys/sys/elf32.h" "sys/sys/elf64.h" "sys/sys/elf_common.h"];
@@ -8,7 +8,7 @@ mkDerivation {
     buildFreebsd.bmakeMinimal  # TODO bmake??
     buildFreebsd.install buildPackages.m4
   ];
-  preBuild = ''
+  preBuild = lib.optionalString stdenv.cc.isClang ''
     export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -D_VA_LIST_DECLARED -D_SIZE_T -D_WCHAR_T"
   '';
 }
diff --git a/pkgs/os-specific/bsd/freebsd/libjail.nix b/pkgs/os-specific/bsd/freebsd/libjail.nix
index e0f076966fa8..a2c30c2e90e5 100644
--- a/pkgs/os-specific/bsd/freebsd/libjail.nix
+++ b/pkgs/os-specific/bsd/freebsd/libjail.nix
@@ -1,8 +1,8 @@
-{ mkDerivation, ...}:
+{ mkDerivation, lib, stdenv, ...}:
 mkDerivation {
   path = "lib/libjail";
   MK_TESTS = "no";
-  preBuild = ''
+  preBuild = lib.optionalString stdenv.cc.isClang ''
     export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -D_VA_LIST_DECLARED"
   '';
 }
diff --git a/pkgs/os-specific/bsd/freebsd/libkvm.nix b/pkgs/os-specific/bsd/freebsd/libkvm.nix
index 09a9f9ee1aed..05afbfe9788c 100644
--- a/pkgs/os-specific/bsd/freebsd/libkvm.nix
+++ b/pkgs/os-specific/bsd/freebsd/libkvm.nix
@@ -1,11 +1,11 @@
-{ mkDerivation, libc, libelf, ...}:
+{ mkDerivation, stdenv, lib, libelf, ...}:
 mkDerivation {
   path = "lib/libkvm";
   extraPaths = ["sys"];
   buildInputs = [libelf];
   MK_TESTS = "no";
 
-  preBuild = ''
+  preBuild = lib.optionalString stdenv.cc.isClang ''
     export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -D_VA_LIST_DECLARED -D_SIZE_T -D_WCHAR_T"
   '';
 }
diff --git a/pkgs/os-specific/bsd/freebsd/libncurses-tinfo.nix b/pkgs/os-specific/bsd/freebsd/libncurses-tinfo.nix
index 9abfefa55c2a..70c1490cef9c 100644
--- a/pkgs/os-specific/bsd/freebsd/libncurses-tinfo.nix
+++ b/pkgs/os-specific/bsd/freebsd/libncurses-tinfo.nix
@@ -1,9 +1,9 @@
-{ mkDerivation, ...}:
+{ mkDerivation, lib, stdenv, ...}:
 mkDerivation {
   path = "lib/ncurses/tinfo";
   extraPaths = ["lib/ncurses" "contrib/ncurses" "lib/Makefile.inc"];
   MK_TESTS = "no";
-  preBuild = ''
+  preBuild = lib.optionalString stdenv.cc.isClang ''
     export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -D_VA_LIST_DECLARED -D_SIZE_T -D_WCHAR_T"
   '';
 }
diff --git a/pkgs/os-specific/bsd/freebsd/libnv.nix b/pkgs/os-specific/bsd/freebsd/libnv.nix
index d72caf260741..89aaa729482d 100644
--- a/pkgs/os-specific/bsd/freebsd/libnv.nix
+++ b/pkgs/os-specific/bsd/freebsd/libnv.nix
@@ -1,10 +1,10 @@
-{ mkDerivation, libc, ...}:
+{ mkDerivation, stdenv, lib, ...}:
 mkDerivation {
   path = "lib/libnv";
   extraPaths = ["sys/contrib/libnv" "sys/sys"];
   buildInputs = [];
   MK_TESTS = "no";
-  preBuild = ''
+  preBuild = lib.optionalString stdenv.cc.isClang ''
     export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -D_VA_LIST_DECLARED -D_SIZE_T -D_WCHAR_T"
   '';
 }
diff --git a/pkgs/os-specific/bsd/freebsd/libsm.nix b/pkgs/os-specific/bsd/freebsd/libsm.nix
index 0cce0eb0b348..c5b5c79b8e99 100644
--- a/pkgs/os-specific/bsd/freebsd/libsm.nix
+++ b/pkgs/os-specific/bsd/freebsd/libsm.nix
@@ -1,11 +1,11 @@
-{ mkDerivation, ...}:
+{ mkDerivation, lib, stdenv, ...}:
 mkDerivation {
   path = "lib/libsm";
   extraPaths = ["contrib/sendmail"];
   postPatch = ''
     sed -E -i -e '/^INTERNALLIB.*/d' $BSDSRCDIR/lib/libsm/Makefile
   '';
-  preBuild = ''
+  preBuild = lib.optionalString stdenv.cc.isClang ''
     export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -D_VA_LIST_DECLARED -D_SIZE_T -D_WCHAR_T"
   '';
   MK_TESTS = "no";
diff --git a/pkgs/os-specific/bsd/freebsd/libutil.nix b/pkgs/os-specific/bsd/freebsd/libutil.nix
index 4567da3eff2e..cf466567e483 100644
--- a/pkgs/os-specific/bsd/freebsd/libutil.nix
+++ b/pkgs/os-specific/bsd/freebsd/libutil.nix
@@ -1,8 +1,8 @@
-{ mkDerivation, ...}:
+{ mkDerivation, lib, stdenv, ...}:
 mkDerivation {
   path = "lib/libutil";
   extraPaths = ["lib/libc/gen"];
-  preBuild = ''
+  preBuild = lib.optionalString stdenv.cc.isClang ''
     export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -D_VA_LIST_DECLARED -D_SIZE_T"
   '';
   MK_TESTS = "no";
diff --git a/pkgs/os-specific/bsd/freebsd/libxo.nix b/pkgs/os-specific/bsd/freebsd/libxo.nix
index 633d88d441ee..c4d30b84a45f 100644
--- a/pkgs/os-specific/bsd/freebsd/libxo.nix
+++ b/pkgs/os-specific/bsd/freebsd/libxo.nix
@@ -1,9 +1,9 @@
-{ mkDerivation, ...}:
+{ mkDerivation, stdenv, lib, ...}:
 mkDerivation {
   path = "lib/libxo";
   extraPaths = ["contrib/libxo"];
   MK_TESTS = "no";
-  preBuild = ''
+  preBuild = lib.optionalString stdenv.cc.isClang ''
     export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -D_VA_LIST_DECLARED -D_SIZE_T -D_WCHAR_T"
   '';
 }
diff --git a/pkgs/os-specific/bsd/freebsd/mtree.nix b/pkgs/os-specific/bsd/freebsd/mtree.nix
index e89129886058..474e7b7520f6 100644
--- a/pkgs/os-specific/bsd/freebsd/mtree.nix
+++ b/pkgs/os-specific/bsd/freebsd/mtree.nix
@@ -13,6 +13,7 @@ mkDerivation {
   # _VA_LIST is required to prevent freebsd headers from clashing with clang headers
   preBuild = ''
     export NIX_LDFLAGS="$NIX_LDFLAGS -lmd -lnetbsd ${if compatIsNeeded then "-legacy" else ""} ${if stdenv.isFreeBSD then "-lutil" else ""}"
+  '' + lib.optionalString stdenv.cc.isClang ''
     export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -D_VA_LIST"
   '';
 }
diff --git a/pkgs/stdenv/freebsd/default.nix b/pkgs/stdenv/freebsd/default.nix
index 4fd377d0e359..67c8d5083207 100644
--- a/pkgs/stdenv/freebsd/default.nix
+++ b/pkgs/stdenv/freebsd/default.nix
@@ -224,7 +224,7 @@ in
           name = "freebsd-boot-1-bintools";
           inherit (prevStage.freebsd) libc;
           inherit (prevStage) gnugrep coreutils;
-          bintools = prevStage.bintools-unwrapped;
+          bintools = prevStage.llvmPackages_16.bintools-unwrapped;
           propagateDoc = false;
           nativeTools = false;
           nativeLibc = false;
@@ -244,4 +244,70 @@ in
         '';
     };
   })
+
+  (prevStage: let
+    fetchurlBoot = import ../../build-support/fetchurl {
+      inherit lib stdenvNoCC;
+      curl = prevStage.curl;
+    };
+
+    bsdcp = (prevStage.runCommand "bsdcp" {} "mkdir -p $out/bin; cp ${prevStage.freebsd.cp}/bin/cp $out/bin/bsdcp");
+
+    stdenvNoCC = import ../generic {
+      inherit config fetchurlBoot;
+      name = "stdenvNoCC-freebsd";
+      buildPlatform = localSystem;
+      hostPlatform = localSystem;
+      targetPlatform = localSystem;
+      initialPath = [ prevStage.coreutils prevStage.gnutar prevStage.findutils prevStage.gnumake prevStage.gnused prevStage.patchelf prevStage.gnugrep prevStage.gawk prevStage.diffutils prevStage.patch prevStage.bash prevStage.gzip prevStage.bzip2 prevStage.xz bsdcp];
+      shell = "${prevStage.bash}/bin/bash";
+      cc = null;
+    };
+
+    in rec {
+    inherit config overlays;
+    stdenv = import ../generic {
+      inherit config fetchurlBoot;
+      name = "stdenv-freebsd";
+      buildPlatform = localSystem;
+      hostPlatform = localSystem;
+      targetPlatform = localSystem;
+      initialPath = [ prevStage.coreutils prevStage.gnutar prevStage.findutils prevStage.gnumake prevStage.gnused prevStage.patchelf prevStage.gnugrep prevStage.gawk prevStage.diffutils prevStage.patch prevStage.bash prevStage.gzip prevStage.bzip2 prevStage.xz bsdcp];
+      extraNativeBuildInputs = [./unpack-source.sh];
+      shell = "${prevStage.bash}/bin/bash";
+      cc = import ../../build-support/cc-wrapper ({
+        inherit lib stdenvNoCC;
+        name = "freebsd-cc";
+        nixSupport = {
+          cc-ldflags = ["-L${lib.getLib prevStage.freebsd.libdl}/lib" "--push-state" "--as-needed" "-lgcc_s" "--pop-state"];
+        };
+        inherit (prevStage.freebsd) libc;
+        inherit (prevStage) gnugrep coreutils;
+        propagateDoc = false;
+        nativeTools = false;
+        nativeLibc = false;
+        cc = prevStage.gcc-unwrapped;
+        isGNU = true;
+        bintools = import ../../build-support/bintools-wrapper {
+          inherit lib stdenvNoCC;
+          name = "freebsd-bintools";
+          inherit (prevStage.freebsd) libc;
+          inherit (prevStage) gnugrep coreutils;
+          bintools = prevStage.llvmPackages_16.bintools-unwrapped;
+          propagateDoc = false;
+          nativeTools = false;
+          nativeLibc = false;
+        };
+      });
+      overrides = self: super: {
+        #curl = prevStage.curl;
+        #bash = prevStage.bash;
+        inherit (prevStage) fetchurl;
+      };
+      preHook = ''
+          export NIX_ENFORCE_PURITY="''${NIX_ENFORCE_PURITY-1}"
+          export NIX_ENFORCE_NO_NATIVE="''${NIX_ENFORCE_NO_NATIVE-1}"
+        '';
+    };
+  })
 ]
