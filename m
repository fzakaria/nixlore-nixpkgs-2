From: "Audrey Dutcher" <rhelmot@emotionlabs.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 059/100] make /bin cross compile
Date: Tue, 12 Sep 2023 18:29:50 +0000
Message-ID: <254801.patch.65120f842f46@nixpkgs.nixlore.dev>
In-Reply-To: <254801@nixpkgs.nixlore.dev>
References: <254801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254801/commits/65120f842f460ff2cd02ebc2e79470fcf8045e78
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/bsd/freebsd/bin.nix   | 23 ++++++-----------------
 pkgs/os-specific/bsd/freebsd/libmd.nix |  4 ++--
 2 files changed, 8 insertions(+), 19 deletions(-)

diff --git a/pkgs/os-specific/bsd/freebsd/bin.nix b/pkgs/os-specific/bsd/freebsd/bin.nix
index d9259db675bf..ba13f7c001c8 100644
--- a/pkgs/os-specific/bsd/freebsd/bin.nix
+++ b/pkgs/os-specific/bsd/freebsd/bin.nix
@@ -1,4 +1,4 @@
-{ libc, mkDerivation, buildPackages, buildFreebsd, libjail, libmd, libnetbsd, libcapsicum, libcasper, libelf, libxo, libncurses-tinfo, libedit, lib, stdenv, libkvm, ...}:
+{ mkDerivation, pkgsBuildBuild, buildPackages, buildFreebsd, libjail, libmd, libnetbsd, libcapsicum, libcasper, libelf, libxo, libncurses-tinfo, libedit, libkvm, ...}:
 mkDerivation {
   pname = "bins";
   path = "bin";
@@ -21,26 +21,15 @@ mkDerivation {
     sed -E -i -e 's/mktemp -t ka/mktemp -t kaXXXXXX/' $BSDSRCDIR/bin/sh/mkbuiltins $BSDSRCDIR/bin/sh/mktokens
   '';
 
-  preBuild = lib.optionalString stdenv.cc.isClang ''
-    #export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -D_VA_LIST -D_VA_LIST_DECLARED -Dva_list=__builtin_va_list -D_SIZE_T -D_WCHAR_T"
-  '' + ''
+  preBuild = ''
     export NIX_CFLAGS_COMPILE="-I$BSDSRCDIR/sys $NIX_CFLAGS_COMPILE -D_WCHAR_T -D_VA_LIST -D_VA_LIST_DECLARED -Dva_list=__builtin_va_list -D_SIZE_T"
     make -C $BSDSRCDIR/lib/libsm $makeFlags
+
+    make -C $BSDSRCDIR/bin/sh $makeFlags "CC=${pkgsBuildBuild.clang}/bin/clang" CFLAGS="-D__unused= -D__printf0like\(a,b\)= -D__dead2=" mkbuiltins mksyntax mktokens mknodes
+    make -C $BSDSRCDIR/bin/csh $makeFlags "CC=${pkgsBuildBuild.clang}/bin/clang" CFLAGS="-D__unused= -D__printf0like\(a,b\)= -D__dead2= -I$BSDSRCDIR/contrib/tcsh -I." gethost
   '';
 
   preInstall = ''
-    makeFlags="$makeFlags -j1"
+    makeFlags="$makeFlags ROOTDIR=$out/root"
   '';
-
-  #postBuild = ''
-  #  make -C $BSDSRCDIR/sbin $makeFlags
-  #  make -C $BSDSRCDIR/usr.bin $makeFlags
-  #  make -C $BSDSRCDIR/usr.sbin $makeFlags
-  #'';
-
-  #postInstall = ''
-  #  make -C $BSDSRCDIR/sbin $makeFlags install
-  #  make -C $BSDSRCDIR/usr.bin $makeFlags install
-  #  make -C $BSDSRCDIR/usr.sbin $makeFlags install
-  #'';
 }
diff --git a/pkgs/os-specific/bsd/freebsd/libmd.nix b/pkgs/os-specific/bsd/freebsd/libmd.nix
index 914fc43de382..6c739ad304fd 100644
--- a/pkgs/os-specific/bsd/freebsd/libmd.nix
+++ b/pkgs/os-specific/bsd/freebsd/libmd.nix
@@ -1,8 +1,8 @@
-{ lib, stdenv, mkDerivation, bmakeMinimal, freebsdSetupHook, bsdSetupHook, ...}:
+{ lib, stdenv, mkDerivation, freebsdSetupHook, bsdSetupHook, buildFreebsd, ...}:
 mkDerivation {
   path = "lib/libmd";
   extraPaths = ["sys/sys/md5.h" "sys/crypto/sha2" "sys/crypto/skein"];
-  nativeBuildInputs = [bmakeMinimal bsdSetupHook freebsdSetupHook];
+  nativeBuildInputs = [buildFreebsd.bmakeMinimal bsdSetupHook freebsdSetupHook];
 
   makeFlags = [
     "STRIP=-s" # flag to install, not command
