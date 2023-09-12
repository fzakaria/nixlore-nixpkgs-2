From: "Audrey Dutcher" <rhelmot@emotionlabs.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 034/100] disambiguate bootstrap files; make mtree work
Date: Tue, 12 Sep 2023 18:29:25 +0000
Message-ID: <254801.patch.1886dbe1bb4a@nixpkgs.nixlore.dev>
In-Reply-To: <254801@nixpkgs.nixlore.dev>
References: <254801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254801/commits/1886dbe1bb4a0c081d93d5359aaad980af813f24
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/bsd/freebsd/include.nix      |   7 +-
 pkgs/os-specific/bsd/freebsd/mtree.nix        |  12 +--
 .../patches/freebsd14/mtree-Makefile.patch    |   8 +-
 .../bootstrap-files/bootstrapFiles.nix        |  17 ++-
 pkgs/stdenv/freebsd/default.nix               | 101 +++++++++++++-----
 pkgs/stdenv/freebsd/linkBS.sh                 |   6 ++
 pkgs/stdenv/freebsd/unpack-bootstrap-files.sh |   2 +-
 7 files changed, 109 insertions(+), 44 deletions(-)
 create mode 100644 pkgs/stdenv/freebsd/linkBS.sh

diff --git a/pkgs/os-specific/bsd/freebsd/include.nix b/pkgs/os-specific/bsd/freebsd/include.nix
index 0a37f156eca8..0e3111a08c28 100644
--- a/pkgs/os-specific/bsd/freebsd/include.nix
+++ b/pkgs/os-specific/bsd/freebsd/include.nix
@@ -1,4 +1,4 @@
-{ mkDerivation, buildPackages, buildFreebsd, lib, hostVersion, mtree, pkgsBuildBuild, ... }:
+{ mkDerivation, buildPackages, buildFreebsd, lib, hostVersion, pkgsBuildBuild, ... }:
 mkDerivation {
   isStatic = true;
   inherit hostVersion;
@@ -15,10 +15,7 @@ mkDerivation {
     buildFreebsd.bmakeMinimal
     buildFreebsd.install
     buildPackages.mandoc buildPackages.groff /*nbperf*/ buildFreebsd.rpcgen
-
-    # HACK use NetBSD's for now
-    #buildPackages.netbsd.mtree
-    mtree
+    buildFreebsd.mtree
   ];
 
   patches = [
diff --git a/pkgs/os-specific/bsd/freebsd/mtree.nix b/pkgs/os-specific/bsd/freebsd/mtree.nix
index d31697ccac63..dbba8c7b154d 100644
--- a/pkgs/os-specific/bsd/freebsd/mtree.nix
+++ b/pkgs/os-specific/bsd/freebsd/mtree.nix
@@ -1,15 +1,15 @@
-{ mkDerivation, patchesRoot, libnetbsd, hostArchBsd, ... }:
+{ mkDerivation, patchesRoot, libnetbsd, libmd, compatIfNeeded, ... }:
 mkDerivation {
   path = "contrib/mtree";
-  extraPaths = [ "contrib/mknod" "sbin/mknod" "sys" "include" "lib/libnetbsd" "lib/libutil" "lib/libmd" ];
-  #buildInputs = [libnetbsd];
+  extraPaths = [ "contrib/mknod" ];
+  buildInputs = compatIfNeeded ++ [libmd libnetbsd];
 
   patches = [ /${patchesRoot}/mtree-Makefile.patch ];
 
   postPatch = ''
     ln -s $BSDSRCDIR/contrib/mknod/*.c $BSDSRCDIR/contrib/mknod/*.h $BSDSRCDIR/contrib/mtree
-    ln -s $BSDSRCDIR/sys/${hostArchBsd}/include $BSDSRCDIR/sys/machine
-    ln -s $BSDSRCDIR/sys/x86/include/*.h $BSDSRCDIR/sys/x86   # uhhhhhhhh
   '';
-  NIX_DEBUG=1;
+  preBuild = ''
+    export NIX_LDFLAGS="$NIX_LDFLAGS -lmd -lnetbsd -legacy"
+  '';
 }
diff --git a/pkgs/os-specific/bsd/freebsd/patches/freebsd14/mtree-Makefile.patch b/pkgs/os-specific/bsd/freebsd/patches/freebsd14/mtree-Makefile.patch
index 5a29570b41a8..2a6e560d1d28 100644
--- a/pkgs/os-specific/bsd/freebsd/patches/freebsd14/mtree-Makefile.patch
+++ b/pkgs/os-specific/bsd/freebsd/patches/freebsd14/mtree-Makefile.patch
@@ -1,6 +1,6 @@
 --- a/contrib/mtree/Makefile	2023-12-04 23:02:13.919144141 -0700
 +++ b/contrib/mtree/Makefile		2023-12-04 23:02:58.371810109 -0700
-@@ -10,11 +10,13 @@
+@@ -10,8 +10,8 @@
  SRCS=  compare.c crc.c create.c excludes.c misc.c mtree.c spec.c specspec.c \
         verify.c getid.c pack_dev.c only.c
  .if (${HOSTPROG:U} == "")
@@ -11,9 +11,3 @@
  .endif
 
  CPPFLAGS+=	-I${NETBSDSRCDIR}/sbin/mknod
-+CPPFLAGS+=	-I${BSDSRCDIR}/sys -I${BSDSRCDIR}/include -I${BSDSRCDIR}/sys/sys -I${BSDSRCDIR}/lib/libnetbsd -I${BSDSRCDIR}/lib/libutil -I${BSDSRCDIR}/lib/libmd -I${BSDSRCDIR}/sys/crypto/sha2
-+CFLAGS+=	-I${BSDSRCDIR}/sys -I${BSDSRCDIR}/include -I${BSDSRCDIR}/sys/sys -I${BSDSRCDIR}/lib/libnetbsd -I${BSDSRCDIR}/lib/libutil -I${BSDSRCDIR}/lib/libmd -I${BSDSRCDIR}/sys/crypto/sha2
- .PATH:		${NETBSDSRCDIR}/sbin/mknod
-
- .include <bsd.prog.mk>
-
diff --git a/pkgs/stdenv/freebsd/bootstrap-files/bootstrapFiles.nix b/pkgs/stdenv/freebsd/bootstrap-files/bootstrapFiles.nix
index 375ab2755870..9c8d0b80d570 100644
--- a/pkgs/stdenv/freebsd/bootstrap-files/bootstrapFiles.nix
+++ b/pkgs/stdenv/freebsd/bootstrap-files/bootstrapFiles.nix
@@ -2,7 +2,17 @@
 let
   pkgs = pkgsCross.${system};
   tar-all = name: pkgs: (runCommand name {} ''
-    tar -cJf $out ${lib.concatStringsSep " " (lib.flatten (map (pkg: ["-C" pkg "."]) pkgs))}
+    base=$PWD
+    mkdir nix-support
+    for dir in ${lib.concatStringsSep " " pkgs}; do
+      cd "$dir/nix-support" 2>/dev/null || continue
+      for f in $(find . -type f); do
+        mkdir -p "$base/nix-support/$(dirname $f)"
+        cat $f >>"$base/nix-support/$f"
+      done
+    done
+    rm -f $base/nix-support/propagated-build-inputs
+    tar -cJf $out ${lib.concatStringsSep " " (lib.flatten (map (pkg: ["-C" pkg "."]) pkgs))} -C $base ./nix-support
   '');
   static = import ./static.nix { inherit stdenvAdapters pkgs; };
 in
@@ -26,6 +36,9 @@ in
     xz                   # unpack dependency
     (lib.getBin curl)    # unpack dependency and git dependency
     iconv                # git dependency
+    cacert.out           # curl dependency
+    openssl.out          # curl dependency
+    (lib.getBin openssl) # curl dependency
     binutils-unwrapped   # stdenv dependency
     llvmPackages_16.clang-unwrapped  # stdenv dependency
     (runCommand "bsdcp" {} "mkdir -p $out/bin; cp ${freebsd.cp}/bin/cp $out/bin/bsdcp")  # stdenv dependency
@@ -57,6 +70,7 @@ in
     (lib.getLib brotli)
     (lib.getLib libidn2)
     (lib.getLib zstd)
+    (lib.getLib openssl)
 
     # headers
     (lib.getDev curl)
@@ -67,6 +81,7 @@ in
     (lib.getDev ncurses)
     (lib.getDev readline)
     (lib.getDev bzip2)
+    (lib.getDev openssl)
     (lib.getDev llvmPackages_16.libcxx)
     (lib.getDev llvmPackages_16.libcxxabi)
     (lib.getDev llvmPackages_16.compiler-rt)
diff --git a/pkgs/stdenv/freebsd/default.nix b/pkgs/stdenv/freebsd/default.nix
index eaa15b9923ed..ce2f01d0ade4 100644
--- a/pkgs/stdenv/freebsd/default.nix
+++ b/pkgs/stdenv/freebsd/default.nix
@@ -39,21 +39,76 @@ in
 [
   ({}: let
     bootstrap-tools = (derivation {
+      inherit system;
       name = "bootstrap-tools";
-      pname = "bootstrap-tools";
       builder = all-bootstrap-files.bash;
       args = [ ./unpack-bootstrap-files.sh ];
       inherit (all-bootstrap-files) tar unxz mkdir chmod bootstrapFiles;
-      inherit system;
-      shellPath = "bin/bash";
+    });
 
-      version = "16";  # clang version
+    linkBS = (attrs: derivation attrs // {
+      name = builtins.baseNameOf (builtins.elemAt attrs.paths 0);
+      src = bootstrap-tools;
+      builder = all-bootstrap-files.bash;
+      args = [./linkBS.sh];
+      paths = attrs.paths;
+      PATH = "${bootstrap-tools}/bin";
     });
 
+    patchelf = linkBS { paths = [ "bin/patchelf" ]; };
+    bash = linkBS { paths = ["bin/bash"]; shell = "bin/bash"; };
+    curl = linkBS { paths = ["bin/curl" "bin/curl-config" ]; };
+    clang = linkBS { paths = [ "bin/clang" ]; version = "16"; };
+    coreutils = linkBS { paths = map (str: "bin/" + str) [
+      "arch" "base64" "basename" "cat" "chcon"
+      "chgrp" "chmod" "chown" "chroot" "cksum"
+      "comm" "cp" "csplit" "cut" "date"
+      "dd" "df" "dir" "dircolors" "dirname"
+      "du" "echo" "env" "expand" "expr"
+      "factor" "false" "fmt" "fold" "groups"
+      "head" "hostid" "hostname" "id" "install"
+      "join" "kill" "link" "ln" "logname"
+      "ls" "md5sum" "mkdir" "mkfifo" "mknod"
+      "mktemp" "mv" "nice" "nl" "nohup"
+      "nproc" "numfmt" "od" "paste" "pathchk"
+      "pinky" "pr" "printenv" "printf" "ptx"
+      "pwd" "readlink" "realpath" "rm" "rmdir"
+      "runcon" "seq" "shred" "shuf" "sleep"
+      "sort" "split" "stat" "stdbuf" "stty"
+      "sum" "tac" "tail" "tee" "test"
+      "timeout" "touch" "tr" "true" "truncate"
+      "tsort" "tty" "uname" "unexpand" "uniq"
+      "unlink" "uptime" "users" "vdir" "wc"
+      "who" "whoami" "yes"
+    ]; };
+    diffutils = linkBS { paths = map (str: "bin/" + str) [
+      "diff" "cmp" "diff3" "sdiff"
+    ]; };
+    findutils = linkBS { paths = map (str: "bin/" + str) [
+      "find" "locate" "updatedb" "xargs"
+    ]; };
+    iconv = linkBS { paths = [ "bin/iconv" ]; };
+    patch = linkBS { paths = [ "bin/patch" ]; };
+    gnutar = linkBS { paths = [ "bin/tar" ]; };
+    gawk = linkBS { paths = [ "bin/awk" "bin/gawk" ]; };
+    gnumake = linkBS { paths = [ "bin/make" ]; };
+    gnugrep = linkBS { paths = [ "bin/grep" "bin/egrep" "bin/fgrep" "bin/rgrep" ]; };
+    gnused = linkBS { paths = [ "bin/sed" ]; };
+    gzip = linkBS { paths = [ "bin/gzip" "bin/gunzip" ]; };
+    bzip2 = linkBS { paths = [ "bin/bzip2" ]; };
+    xz = linkBS { paths = [ "bin/xz" "bin/unxz" ]; };
+    cacert = linkBS { paths = [ "etc/ssl/certs" "nix-support/setup-hook" ]; };
+    binutils = linkBS { paths = map (str: "bin/" + str) [
+      "ld" "as" "gold" "addr2line" "ar" "c++filt"
+      "dlltool" "elfedit" "gprof" "gprofng" "nlmconv"
+      "nm" "objcopy" "ranlinb" "readelf" "size"
+      "strings" "strip" "windmc" "windres"
+    ]; };
+
+
     fetchurl = import ../../build-support/fetchurl {
-      inherit lib;
+      inherit lib curl;
       stdenvNoCC = stdenvNoCC;
-      curl = bootstrap-tools;
     };
 
     stdenvNoCC = import ../generic {
@@ -63,7 +118,7 @@ in
       hostPlatform = localSystem;
       targetPlatform = localSystem;
       initialPath = [ bootstrap-tools ];
-      shell = "${bootstrap-tools}/bin/bash";
+      shell = "${bash}/bin/bash";
       fetchurlBoot = fetchurl;
       cc = null;
     };
@@ -74,8 +129,8 @@ in
       buildPlatform = localSystem;
       hostPlatform = localSystem;
       targetPlatform = localSystem;
-      initialPath = [bootstrap-tools];
-      shell = "${bootstrap-tools}/bin/bash";
+      initialPath = [coreutils gnutar findutils gnumake gnused patchelf gnugrep gawk diffutils patch bash xz gzip bzip2];
+      shell = "${bash}/bin/bash";
       fetchurlBoot = fetchurl;
       extraNativeBuildInputs = [./unpack-source.sh];
       cc = import ../../build-support/cc-wrapper ({
@@ -90,9 +145,9 @@ in
         propagateDoc = false;
         nativeTools = false;
         nativeLibc = false;
-        gnugrep = bootstrap-tools;
-        coreutils = bootstrap-tools;
-        cc = bootstrap-tools;
+        gnugrep = gnugrep;
+        coreutils = coreutils;
+        cc = clang;
         #libcxx = bootstrap-tools;
         isClang = true;
         bintools = import ../../build-support/bintools-wrapper {
@@ -103,22 +158,20 @@ in
           propagateDoc = false;
           nativeTools = false;
           nativeLibc = false;
-          bintools = bootstrap-tools;
-          gnugrep = bootstrap-tools;
-          coreutils = bootstrap-tools;
+          bintools = binutils;
+          gnugrep = gnugrep;
+          coreutils = coreutils;
         };
       });
       overrides = self: super: {
         inherit bootstrap-tools fetchurl;
-        #bash = bootstrap-tools;
-        freebsd = super.freebsd.overrideScope (self': super': {
-          boot-install = bootstrap-tools;
-          install = bootstrap-tools;
-          iconv = bootstrap-tools;
-        });
-        curl = bootstrap-tools;
-        cacert = bootstrap-tools;
-        iconv = bootstrap-tools;
+        #freebsd = super.freebsd.overrideScope (self': super': {
+        #  boot-install = bootstrap-tools;
+        #  install = bootstrap-tools;
+        #});
+        curl = curl;
+        cacert = cacert;
+        iconv = iconv;
       };
       preHook = ''
           export NIX_ENFORCE_PURITY="''${NIX_ENFORCE_PURITY-1}"
diff --git a/pkgs/stdenv/freebsd/linkBS.sh b/pkgs/stdenv/freebsd/linkBS.sh
new file mode 100644
index 000000000000..7f17630ee23a
--- /dev/null
+++ b/pkgs/stdenv/freebsd/linkBS.sh
@@ -0,0 +1,6 @@
+#!/usr/bin/env bash
+
+for path in $paths; do
+    mkdir -p $out/$(dirname $path)
+    ln -s $src/$path $out/$path
+done
diff --git a/pkgs/stdenv/freebsd/unpack-bootstrap-files.sh b/pkgs/stdenv/freebsd/unpack-bootstrap-files.sh
index f8dfd368d570..51f34fefcde1 100644
--- a/pkgs/stdenv/freebsd/unpack-bootstrap-files.sh
+++ b/pkgs/stdenv/freebsd/unpack-bootstrap-files.sh
@@ -9,7 +9,7 @@ for f in $($out/bin/find $out/lib -type f); do
     patchelf --set-rpath $out/lib $f
 done
 for f in $($out/bin/find $out -type f); do
-    grep -I /nix/store $f >/dev/null && sed -E -i -e 's_/nix/store/[^/]+_'"$out"'_g' $f
+    grep -I /nix/store $f >/dev/null && sed -E -i -e 's_/nix/store/[^/":]+_'"$out"'_g' $f
 done
 $out/bin/cp $mkdir $tar $unxz $out/bin
 $out/bin/cp $builder $out/bin/bash
