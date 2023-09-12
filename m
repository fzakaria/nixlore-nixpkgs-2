From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 091/100] Fix freebsd stdenv
Date: Tue, 12 Sep 2023 18:30:22 +0000
Message-ID: <254801.patch.93c5a51d8a8f@nixpkgs.nixlore.dev>
In-Reply-To: <254801@nixpkgs.nixlore.dev>
References: <254801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254801/commits/93c5a51d8a8f96b3ef17f3715c3d1d0b9217242c
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/gcc/common/builder.nix | 3 ++-
 pkgs/development/compilers/gcc/default.nix        | 2 ++
 pkgs/os-specific/bsd/freebsd/bin.nix              | 4 ++--
 pkgs/os-specific/bsd/freebsd/libc.nix             | 5 -----
 pkgs/os-specific/bsd/freebsd/libncurses-tinfo.nix | 2 +-
 pkgs/os-specific/bsd/freebsd/make-derivation.nix  | 3 ++-
 6 files changed, 9 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/compilers/gcc/common/builder.nix b/pkgs/development/compilers/gcc/common/builder.nix
index cf83347047b1..a32601cea10b 100644
--- a/pkgs/development/compilers/gcc/common/builder.nix
+++ b/pkgs/development/compilers/gcc/common/builder.nix
@@ -2,6 +2,7 @@
 , stdenv
 , enableMultilib
 , buildPackages
+, freebsd
 }:
 
 let
@@ -132,7 +133,7 @@ originalAttrs: (stdenv.mkDerivation (finalAttrs: originalAttrs // {
 
             "CFLAGS_FOR_TARGET=$EXTRA_FLAGS_FOR_TARGET $EXTRA_LDFLAGS_FOR_TARGET"
             "CXXFLAGS_FOR_TARGET=$EXTRA_FLAGS_FOR_TARGET $EXTRA_LDFLAGS_FOR_TARGET"
-            "FLAGS_FOR_TARGET=$EXTRA_FLAGS_FOR_TARGET $EXTRA_LDFLAGS_FOR_TARGET"
+            "FLAGS_FOR_TARGET=$EXTRA_FLAGS_FOR_TARGET $EXTRA_LDFLAGS_FOR_TARGET${lib.optionalString (stdenv.hostPlatform.isFreeBSD) " -idirafter ${freebsd.libncurses-tinfo}/include"}"
         )
 
         if test -z "''${targetConfig-}"; then
diff --git a/pkgs/development/compilers/gcc/default.nix b/pkgs/development/compilers/gcc/default.nix
index e0ca04a13878..eb3acf5800a6 100644
--- a/pkgs/development/compilers/gcc/default.nix
+++ b/pkgs/development/compilers/gcc/default.nix
@@ -14,6 +14,7 @@
 , texinfo ? null
 , perl ? null # optional, for texi2pod (then pod2man)
 , gmp, mpfr, libmpc, gettext, which, patchelf, binutils
+, freebsd
 , isl ? null # optional, for the Graphite optimization framework.
 , zlib ? null
 , libucontext ? null
@@ -143,6 +144,7 @@ let inherit version;
         enableShared
         fetchpatch
         fetchurl
+        freebsd
         gettext
         gmp
         gnat-bootstrap
diff --git a/pkgs/os-specific/bsd/freebsd/bin.nix b/pkgs/os-specific/bsd/freebsd/bin.nix
index ba13f7c001c8..4fdc31ac16bb 100644
--- a/pkgs/os-specific/bsd/freebsd/bin.nix
+++ b/pkgs/os-specific/bsd/freebsd/bin.nix
@@ -25,8 +25,8 @@ mkDerivation {
     export NIX_CFLAGS_COMPILE="-I$BSDSRCDIR/sys $NIX_CFLAGS_COMPILE -D_WCHAR_T -D_VA_LIST -D_VA_LIST_DECLARED -Dva_list=__builtin_va_list -D_SIZE_T"
     make -C $BSDSRCDIR/lib/libsm $makeFlags
 
-    make -C $BSDSRCDIR/bin/sh $makeFlags "CC=${pkgsBuildBuild.clang}/bin/clang" CFLAGS="-D__unused= -D__printf0like\(a,b\)= -D__dead2=" mkbuiltins mksyntax mktokens mknodes
-    make -C $BSDSRCDIR/bin/csh $makeFlags "CC=${pkgsBuildBuild.clang}/bin/clang" CFLAGS="-D__unused= -D__printf0like\(a,b\)= -D__dead2= -I$BSDSRCDIR/contrib/tcsh -I." gethost
+    make -C $BSDSRCDIR/bin/sh $makeFlags "CC=${pkgsBuildBuild.stdenv.cc}/bin/cc" CFLAGS="-D__unused= -D__printf0like\(a,b\)= -D__dead2=" mkbuiltins mksyntax mktokens mknodes
+    make -C $BSDSRCDIR/bin/csh $makeFlags "CC=${pkgsBuildBuild.stdenv.cc}/bin/cc" CFLAGS="-D__unused= -D__printf0like\(a,b\)= -D__dead2= -I$BSDSRCDIR/contrib/tcsh -I." gethost
   '';
 
   preInstall = ''
diff --git a/pkgs/os-specific/bsd/freebsd/libc.nix b/pkgs/os-specific/bsd/freebsd/libc.nix
index 2670e12b9b2b..faad9012e797 100644
--- a/pkgs/os-specific/bsd/freebsd/libc.nix
+++ b/pkgs/os-specific/bsd/freebsd/libc.nix
@@ -182,11 +182,6 @@ mkDerivation rec {
     make -C $BSDSRCDIR/libexec/rtld-elf $makeFlags install
     rm -f $out/libexec/ld-elf.so.1
     mv $out/bin/ld-elf.so.1 $out/libexec
-  '' + lib.optionalString stdenv.hostPlatform.isx86_32 ''
-    NIX_LDFLAGS="$ORIG_NIX_LDFLAGS"
-  '' + lib.optionalString (stdenv.buildPlatform.isFreeBSD) ''
-    make -C $BSDSRCDIR/lib/ncurses/tinfo $makeFlags
-    make -C $BSDSRCDIR/lib/ncurses/tinfo $makeFlags install
   '';
 
   # libc should not be allowed to refer to anything other than itself
diff --git a/pkgs/os-specific/bsd/freebsd/libncurses-tinfo.nix b/pkgs/os-specific/bsd/freebsd/libncurses-tinfo.nix
index 93ea82328504..27ee3b7f6ae8 100644
--- a/pkgs/os-specific/bsd/freebsd/libncurses-tinfo.nix
+++ b/pkgs/os-specific/bsd/freebsd/libncurses-tinfo.nix
@@ -3,7 +3,7 @@ mkDerivation {
   path = "lib/ncurses/tinfo";
   extraPaths = ["lib/ncurses" "contrib/ncurses" "lib/Makefile.inc"];
   patches = /${patchesRoot}/tinfo-host-cc.patch;
-  CC_HOST = "${pkgsBuildBuild.clang}/bin/clang";
+  CC_HOST = "${pkgsBuildBuild.stdenv.cc}/bin/cc";
   MK_TESTS = "no";
   preBuild = ''
     export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -D_VA_LIST -D_VA_LIST_DECLARED -Dva_list=__builtin_va_list -D_SIZE_T -D_WCHAR_T"
diff --git a/pkgs/os-specific/bsd/freebsd/make-derivation.nix b/pkgs/os-specific/bsd/freebsd/make-derivation.nix
index ca0c96d65ad9..0518eea03b6c 100644
--- a/pkgs/os-specific/bsd/freebsd/make-derivation.nix
+++ b/pkgs/os-specific/bsd/freebsd/make-derivation.nix
@@ -1,6 +1,7 @@
 { lib, crossLibcStdenv, stdenv, hostVersion, buildPackages, buildFreebsd, hostArchBsd, compatIfNeeded, filterSource, ... }:
 lib.makeOverridable (attrs: let
-  stdenv' = if (attrs.isStatic or false && stdenv.buildPlatform != stdenv.hostPlatform) then crossLibcStdenv else stdenv;
+  # the use of crossLibcStdenv in the isStatic case is kind of a misnomer but I think it works
+  stdenv' = if (attrs.isStatic or false) then crossLibcStdenv else if (stdenv.buildPlatform != stdenv.hostPlatform) then crossLibcStdenv else stdenv;
 in stdenv'.mkDerivation (rec {
   pname = "${attrs.pname or (baseNameOf attrs.path)}";
   version = hostVersion;
