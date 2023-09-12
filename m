From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 035/100] we attempt the second stage bootstrap
Date: Tue, 12 Sep 2023 18:29:26 +0000
Message-ID: <254801.patch.3c509456f62b@nixpkgs.nixlore.dev>
In-Reply-To: <254801@nixpkgs.nixlore.dev>
References: <254801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254801/commits/3c509456f62b299eec621a9dd3cb5efe23f87552
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/bsd/freebsd/default.nix   |   1 +
 pkgs/os-specific/bsd/freebsd/libc.nix      |   4 +-
 pkgs/os-specific/bsd/freebsd/libnetbsd.nix |   2 +-
 pkgs/os-specific/bsd/freebsd/libutil.nix   |   9 ++
 pkgs/os-specific/bsd/freebsd/mtree.nix     |   9 +-
 pkgs/stdenv/freebsd/default.nix            | 118 ++++++++++++---------
 6 files changed, 89 insertions(+), 54 deletions(-)
 create mode 100644 pkgs/os-specific/bsd/freebsd/libutil.nix

diff --git a/pkgs/os-specific/bsd/freebsd/default.nix b/pkgs/os-specific/bsd/freebsd/default.nix
index 9d1ef984ea5b..96c6bdea73bf 100644
--- a/pkgs/os-specific/bsd/freebsd/default.nix
+++ b/pkgs/os-specific/bsd/freebsd/default.nix
@@ -65,4 +65,5 @@ lib.makeScope newScope (self: with self; {
   libcapsicum = callPackage ./libcapsicum.nix {};
   libcasper = callPackage ./libcasper.nix {};
   libnv = callPackage ./libnv.nix {};
+  libutil = callPackage ./libutil.nix {};
 })
diff --git a/pkgs/os-specific/bsd/freebsd/libc.nix b/pkgs/os-specific/bsd/freebsd/libc.nix
index 17a2bc3affde..cbaf780003e4 100644
--- a/pkgs/os-specific/bsd/freebsd/libc.nix
+++ b/pkgs/os-specific/bsd/freebsd/libc.nix
@@ -89,7 +89,7 @@ mkDerivation rec {
   MK_SYMVER = "yes";
   MK_SSP = "yes";
   MK_NLS = "yes";
-  MK_ICONV = "yes"; # TODO make srctop
+  MK_ICONV = "yes";
   MK_NS_CACHING = "yes";
   MK_INET6_SUPPORT = "yes";
   MK_HESIOD = "yes";
@@ -107,6 +107,8 @@ mkDerivation rec {
   MK_ASAN = "no";
   MK_UBSAN = "no";
 
+  NO_FSCHG = "yes";
+
   postInstall = ''
     pushd ${include}
     find . -type d -exec mkdir -p $out/\{} \;
diff --git a/pkgs/os-specific/bsd/freebsd/libnetbsd.nix b/pkgs/os-specific/bsd/freebsd/libnetbsd.nix
index 1bd3f535468b..6efe1d0bc72c 100644
--- a/pkgs/os-specific/bsd/freebsd/libnetbsd.nix
+++ b/pkgs/os-specific/bsd/freebsd/libnetbsd.nix
@@ -8,7 +8,7 @@ mkDerivation {
      then buildFreebsd.boot-install
      else buildFreebsd.install)
   ];
-  patches = lib.optionals (!stdenv.hostPlatform.isFreeBSD) [
+  patches = [
     ./libnetbsd-do-install.patch
     #./libnetbsd-define-__va_list.patch
   ];
diff --git a/pkgs/os-specific/bsd/freebsd/libutil.nix b/pkgs/os-specific/bsd/freebsd/libutil.nix
new file mode 100644
index 000000000000..4567da3eff2e
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/libutil.nix
@@ -0,0 +1,9 @@
+{ mkDerivation, ...}:
+mkDerivation {
+  path = "lib/libutil";
+  extraPaths = ["lib/libc/gen"];
+  preBuild = ''
+    export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -D_VA_LIST_DECLARED -D_SIZE_T"
+  '';
+  MK_TESTS = "no";
+}
diff --git a/pkgs/os-specific/bsd/freebsd/mtree.nix b/pkgs/os-specific/bsd/freebsd/mtree.nix
index dbba8c7b154d..e89129886058 100644
--- a/pkgs/os-specific/bsd/freebsd/mtree.nix
+++ b/pkgs/os-specific/bsd/freebsd/mtree.nix
@@ -1,15 +1,18 @@
-{ mkDerivation, patchesRoot, libnetbsd, libmd, compatIfNeeded, ... }:
+{ mkDerivation, patchesRoot, libnetbsd, libmd, compatIfNeeded, compatIsNeeded, lib, libutil, stdenv, ... }:
 mkDerivation {
   path = "contrib/mtree";
   extraPaths = [ "contrib/mknod" ];
-  buildInputs = compatIfNeeded ++ [libmd libnetbsd];
+  buildInputs = compatIfNeeded ++ [libmd libnetbsd] ++ lib.optional (stdenv.isFreeBSD) libutil;
 
   patches = [ /${patchesRoot}/mtree-Makefile.patch ];
 
   postPatch = ''
     ln -s $BSDSRCDIR/contrib/mknod/*.c $BSDSRCDIR/contrib/mknod/*.h $BSDSRCDIR/contrib/mtree
   '';
+
+  # _VA_LIST is required to prevent freebsd headers from clashing with clang headers
   preBuild = ''
-    export NIX_LDFLAGS="$NIX_LDFLAGS -lmd -lnetbsd -legacy"
+    export NIX_LDFLAGS="$NIX_LDFLAGS -lmd -lnetbsd ${if compatIsNeeded then "-legacy" else ""} ${if stdenv.isFreeBSD then "-lutil" else ""}"
+    export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -D_VA_LIST"
   '';
 }
diff --git a/pkgs/stdenv/freebsd/default.nix b/pkgs/stdenv/freebsd/default.nix
index ce2f01d0ade4..53090e47b6c4 100644
--- a/pkgs/stdenv/freebsd/default.nix
+++ b/pkgs/stdenv/freebsd/default.nix
@@ -41,24 +41,27 @@ in
     bootstrap-tools = (derivation {
       inherit system;
       name = "bootstrap-tools";
+      pname = "bootstrap-tools";
+      version = "9.9.9";
       builder = all-bootstrap-files.bash;
       args = [ ./unpack-bootstrap-files.sh ];
       inherit (all-bootstrap-files) tar unxz mkdir chmod bootstrapFiles;
     });
 
-    linkBS = (attrs: derivation attrs // {
+    linkBS = (attrs: derivation (attrs // rec {
+      inherit system;
       name = builtins.baseNameOf (builtins.elemAt attrs.paths 0);
       src = bootstrap-tools;
       builder = all-bootstrap-files.bash;
       args = [./linkBS.sh];
       paths = attrs.paths;
       PATH = "${bootstrap-tools}/bin";
-    });
+    }));
 
     patchelf = linkBS { paths = [ "bin/patchelf" ]; };
     bash = linkBS { paths = ["bin/bash"]; shell = "bin/bash"; };
     curl = linkBS { paths = ["bin/curl" "bin/curl-config" ]; };
-    clang = linkBS { paths = [ "bin/clang" ]; version = "16"; };
+    clang = linkBS { paths = [ "bin/clang" "bin/clang++" ]; version = "16"; };
     coreutils = linkBS { paths = map (str: "bin/" + str) [
       "arch" "base64" "basename" "cat" "chcon"
       "chgrp" "chmod" "chown" "chroot" "cksum"
@@ -172,6 +175,7 @@ in
         curl = curl;
         cacert = cacert;
         iconv = iconv;
+        curlReal = super.curl;
       };
       preHook = ''
           export NIX_ENFORCE_PURITY="''${NIX_ENFORCE_PURITY-1}"
@@ -207,50 +211,66 @@ in
   #  };
   #})
 
-  #(prevStage: rec {
-  #  inherit config overlays;
-  #  stdenv = import ../generic {
-  #    inherit config;
-  #    name = "stdenv-freebsd-boot-2";
-  #    buildPlatform = localSystem;
-  #    hostPlatform = localSystem;
-  #    targetPlatform = localSystem;
-  #    initialPath = [ prevStage.coreutils prevStage.gnutar prevStage.findutils prevStage.gnumake prevStage.gnused prevStage.patchelf prevStage.gnugrep prevStage.gawk prevStage.diffutils prevStage.patch prevStage.bash prevStage.gzip prevStage.bzip2 prevStage.xz prevStage.freebsd.cp];
-  #    shell = prevStage.bash;
-  #    fetchurlBoot = prevStage.fetchurl;
-  #    cc = import ../../build-support/cc-wrapper ({
-  #      inherit lib;
-  #      name = "stdenv-freebsd-boot-1-cc";
-  #      stdenvNoCC = prevStage.stdenv;
-  #      inherit (prevStage.freebsd) libc;
-  #      inherit (prevStage) gnugrep coreutils;
-  #      propagateDoc = false;
-  #      nativeTools = false;
-  #      nativeLibc = false;
-  #      cc = prevStage.gcc-unwrapped;
-  #      bintools = import ../../build-support/bintools-wrapper {
-  #        inherit lib;
-  #        stdenvNoCC = prevStage.stdenv;
-  #        name = "bootstrap-tools-bintools-wrapper";
-  #        inherit (prevStage.freebsd) libc;
-  #        inherit (prevStage) gnugrep coreutils;
-  #        bintools = prevStage.bintools-unwrapped;
-  #        propagateDoc = false;
-  #        nativeTools = false;
-  #        nativeLibc = false;
-  #      };
-  #    });
-  #    overrides = self: super: {
-  #      fetchurl = prevStage.fetchurl;
-  #      freebsd = super.freebsd.overrideScope (self': super': {
-  #        boot-install = prevStage.coreutils;
-  #        #curl = bootstrap-tools;
-  #      });
-  #    };
-  #    preHook = ''
-  #        export NIX_ENFORCE_PURITY="''${NIX_ENFORCE_PURITY-1}"
-  #        export NIX_ENFORCE_NO_NATIVE="''${NIX_ENFORCE_NO_NATIVE-1}"
-  #      '';
-  #  };
-  #})
+  (prevStage: let
+    fetchurlBoot = import ../../build-support/fetchurl {
+      inherit lib stdenvNoCC;
+      curl = prevStage.curlReal;
+    };
+
+    bsdcp = (prevStage.runCommand "bsdcp" {} "mkdir -p $out/bin; cp ${prevStage.freebsd.cp}/bin/cp $out/bin/bsdcp");
+
+    stdenvNoCC = import ../generic {
+      inherit config fetchurlBoot;
+      name = "stdenvNoCC-freebsd-boot-1";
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
+      name = "stdenv-freebsd-boot-1";
+      buildPlatform = localSystem;
+      hostPlatform = localSystem;
+      targetPlatform = localSystem;
+      initialPath = [ prevStage.coreutils prevStage.gnutar prevStage.findutils prevStage.gnumake prevStage.gnused prevStage.patchelf prevStage.gnugrep prevStage.gawk prevStage.diffutils prevStage.patch prevStage.bash prevStage.gzip prevStage.bzip2 prevStage.xz bsdcp];
+      extraNativeBuildInputs = [./unpack-source.sh];
+      shell = "${prevStage.bash}/bin/bash";
+      cc = import ../../build-support/cc-wrapper ({
+        inherit lib stdenvNoCC;
+        name = "stdenv-freebsd-boot-1-cc";
+        inherit (prevStage.freebsd) libc;
+        inherit (prevStage) gnugrep coreutils;
+        propagateDoc = false;
+        nativeTools = false;
+        nativeLibc = false;
+        cc = prevStage.gcc-unwrapped;
+        isGNU = true;
+        bintools = import ../../build-support/bintools-wrapper {
+          inherit lib stdenvNoCC;
+          name = "bootstrap-tools-bintools-wrapper";
+          inherit (prevStage.freebsd) libc;
+          inherit (prevStage) gnugrep coreutils;
+          bintools = prevStage.bintools-unwrapped;
+          propagateDoc = false;
+          nativeTools = false;
+          nativeLibc = false;
+        };
+      });
+      overrides = self: super: {
+        curl = prevStage.curlReal;
+        bash = prevStage.bash;
+        gitMinimal = prevStage.gitMinimal;
+      };
+      preHook = ''
+          export NIX_ENFORCE_PURITY="''${NIX_ENFORCE_PURITY-1}"
+          export NIX_ENFORCE_NO_NATIVE="''${NIX_ENFORCE_NO_NATIVE-1}"
+        '';
+    };
+  })
 ]
