From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 023/100] months of work (bsd end)
Date: Tue, 12 Sep 2023 18:29:14 +0000
Message-ID: <254801.patch.5e9ac04a93bf@nixpkgs.nixlore.dev>
In-Reply-To: <254801@nixpkgs.nixlore.dev>
References: <254801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254801/commits/5e9ac04a93bfeec129af0d0dd19bc53d99ed8a28
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/bsd/freebsd/default.nix      |  1 +
 .../bsd/freebsd/make-derivation.nix           |  2 +-
 pkgs/stdenv/freebsd/default.nix               | 87 +++++++++++++++----
 pkgs/stdenv/freebsd/unpack-source.sh          |  2 +-
 pkgs/tools/archivers/gnutar/default.nix       |  6 +-
 pkgs/top-level/unixtools.nix                  | 30 +++++++
 6 files changed, 109 insertions(+), 19 deletions(-)

diff --git a/pkgs/os-specific/bsd/freebsd/default.nix b/pkgs/os-specific/bsd/freebsd/default.nix
index 7749acc61516..60cb3e578889 100644
--- a/pkgs/os-specific/bsd/freebsd/default.nix
+++ b/pkgs/os-specific/bsd/freebsd/default.nix
@@ -42,6 +42,7 @@ lib.makeScope newScope (self: with self; {
   gencat = callPackage ./gencat.nix {};
   libmd = callPackage ../../../development/libraries/libmd {};
   cp = callPackage ./cp.nix {};
+  utils = callPackage ./utils.nix ee;
 
   include = callPackage ./include.nix {};
   csu = callPackage ./csu.nix {};
diff --git a/pkgs/os-specific/bsd/freebsd/make-derivation.nix b/pkgs/os-specific/bsd/freebsd/make-derivation.nix
index 2e3f80d04719..ad4f7b589932 100644
--- a/pkgs/os-specific/bsd/freebsd/make-derivation.nix
+++ b/pkgs/os-specific/bsd/freebsd/make-derivation.nix
@@ -7,7 +7,7 @@ lib.makeOverridable (attrs: let
   #    };
   #  };
   #};
-  stdenv' = if attrs.isStatic or false then crossLibcStdenv else stdenv;  # TODO stdenvNoCC?
+  stdenv' = if (attrs.isStatic or false && stdenv.targetPlatform != stdenv.hostPlatform) then crossLibcStdenv else stdenv;  # TODO stdenvNoCC?
 in stdenv'.mkDerivation (rec {
   pname = "${attrs.pname or (baseNameOf attrs.path)}";
   version = hostVersion;
diff --git a/pkgs/stdenv/freebsd/default.nix b/pkgs/stdenv/freebsd/default.nix
index 60d7aa4da99a..e24cda40622f 100644
--- a/pkgs/stdenv/freebsd/default.nix
+++ b/pkgs/stdenv/freebsd/default.nix
@@ -4,32 +4,31 @@
 
 assert crossSystem == localSystem;
 let inherit (localSystem) system;
-  trivialBuilder = (import ./trivial-builder.nix);
   all-bootstrap-urls-table = {
     x86_64-freebsd14 = {
       bash = {
-        url = "http://192.168.1.9:8000/m5kfzz6pz4w8mll56pv3ksr0jxgi66fs-x86_64-freebsd14-bash";
-        hash = "sha256-1Ke4602F+pe5mUd4c8q1nSCEBHuo2JSZlBs8dZj6vn8=";
+        url = "http://192.168.1.9:8000/7xqibz202wnpcq20l9hzkpd6blb8rn0m-x86_64-freebsd14-bash";
+        hash = "sha256-7f+JfrtJGy3SVyppr9T7SaH4WkjFFjonFwPZkx34/mU=";
       };
       mkdir = {
-        url = "http://192.168.1.9:8000/02zndx9ymf0i74nrww5rhanpy04p7fvk-x86_64-freebsd14-mkdir";
+        url = "http://192.168.1.9:8000/ajb03wdfzmrr29620v37ixgmmbsazqbk-x86_64-freebsd14-mkdir";
         hash = "sha256-Wje9u9mz5kiTNSoPvmvgGwxQRgLnBM+26jPadbUTkpg=";
       };
       tar = {
-        url = "http://192.168.1.9:8000/732g8sama6bgfws06w96h47cc3fch51w-x86_64-freebsd14-tar";
-        hash = "sha256-uZIGRfpPMPFcI1XzDf2brWHKd8gEe1ZP9mhTYjrDo/4=";
+        url = "http://192.168.1.9:8000/mx3d5y48y1xvr7q0hs7f78sxr0rrcpsg-x86_64-freebsd14-tar";
+        hash = "sha256-FtPeqH/IHNmBT9rEzHv9EDOah6VivW9wd7O5x2fMpdE=";
       };
       unxz = {
-        url = "http://192.168.1.9:8000/2ypky4yn38jrwmbb1bcrrknyihgbcda9-x86_64-freebsd14-unxz";
+        url = "http://192.168.1.9:8000/0g3qxarqw5fxk149ly3ig57xwl1avy5j-x86_64-freebsd14-unxz";
         hash = "sha256-yVPhB2tOwGP5aieKTJw+bXdNaM2ye8foo9SJkU3bgEY=";
       };
       chmod = {
-        url = "http://192.168.1.9:8000/74sc194l4iiiq3798mqnvnmyi2qsc2nm-x86_64-freebsd14-chmod";
+        url = "http://192.168.1.9:8000/gj7mlcl06zf7ryy880cjifm30hq5yjx1-x86_64-freebsd14-chmod";
         hash = "sha256-01dHQyHH4xnnMTgKgYFN2ksgXhhnub6fBrgUFSYjRJ0=";
       };
       bootstrapFiles = {
-        url = "http://192.168.1.9:8000/m5r8mmfv6gh8622jxyyk3rgxvdi900gw-x86_64-freebsd14-bootstrap-files.tar.xz";
-        hash = "sha256-KVB1+jwr+cSq9DyBTE0XkMCRgtPy5PMnJpKGqX2Hp9E=";
+        url = "http://192.168.1.9:8000/sp8hl7xmzscm9498npa41czq97q2ghyg-x86_64-freebsd14-bootstrap-files.tar.xz";
+        hash = "sha256-39yv6WfQv0Nno4O72jXmYFaGgTa8xxQcB1j3GIrCQvM=";
       };
     };
   };
@@ -39,13 +38,16 @@ let inherit (localSystem) system;
 in
 [
   ({}: let
-    bootstrap-tools = derivation {
+    bootstrap-tools = (derivation {
       name = "bootstrap-tools";
       builder = all-bootstrap-files.bash;
       args = [ ./unpack-bootstrap-files.sh ];
       inherit (all-bootstrap-files) tar unxz mkdir chmod bootstrapFiles;
       inherit system;
-    };
+      shellPath = "bin/bash";
+
+      version = "16";  # clang version
+    });
 
     fetchurl = import ../../build-support/fetchurl {
       inherit lib;
@@ -61,7 +63,6 @@ in
       targetPlatform = localSystem;
       initialPath = [ bootstrap-tools ];
       shell = "${bootstrap-tools}/bin/bash";
-      #shell = "/usr/local/bin/bash";
       fetchurlBoot = fetchurl;
       cc = null;
     };
@@ -74,11 +75,15 @@ in
       targetPlatform = localSystem;
       initialPath = [bootstrap-tools];
       shell = "${bootstrap-tools}/bin/bash";
-      #shell = "/usr/local/bin/bash";
       fetchurlBoot = fetchurl;
+      extraNativeBuildInputs = [./unpack-source.sh];
       cc = import ../../build-support/cc-wrapper ({
         inherit lib;
         name = "bootstrap-tools-cc-wrapper";
+        nixSupport = {
+          libcxx-ldflags = ["-stdlib=libc++" "-unwind=libunwind" "-lunwind"];
+          libcxx-cxxflags = ["-isystem ${bootstrap-tools}/include/c++/v1"];
+        };
         stdenvNoCC = stdenvNoCC;
         libc = bootstrap-tools;
         propagateDoc = false;
@@ -87,6 +92,7 @@ in
         gnugrep = bootstrap-tools;
         coreutils = bootstrap-tools;
         cc = bootstrap-tools;
+        #libcxx = bootstrap-tools;
         isClang = true;
         bintools = import ../../build-support/bintools-wrapper {
           inherit lib;
@@ -103,7 +109,11 @@ in
       });
       overrides = self: super: {
         inherit bootstrap-tools fetchurl;
-        bash = bootstrap-tools;
+        #bash = bootstrap-tools;
+        freebsd = super.freebsd.overrideScope (self': super': {
+          boot-install = bootstrap-tools;
+          #curl = bootstrap-tools;
+        });
       };
       preHook = ''
           export NIX_ENFORCE_PURITY="''${NIX_ENFORCE_PURITY-1}"
@@ -111,4 +121,51 @@ in
         '';
     };
   in { inherit config overlays stdenv; })
+
+  (prevStage: rec {
+    inherit config overlays;
+    stdenv = import ../generic {
+      inherit config;
+      name = "stdenv-freebsd-boot-1";
+      buildPlatform = localSystem;
+      hostPlatform = localSystem;
+      targetPlatform = localSystem;
+      initialPath = [ prevStage.coreutils prevStage.gnutar prevStage.findutils prevStage.gnumake prevStage.gnused prevStage.patchelf prevStage.gnugrep prevStage.gawk prevStage.diffutils prevStage.patch prevStage.bash prevStage.gzip prevStage.bzip2 prevStage.xz prevStage.freebsd.cp];
+      shell = prevStage.bash;
+      fetchurlBoot = prevStage.fetchurl;
+      cc = import ../../build-support/cc-wrapper ({
+        inherit lib;
+        name = "stdenv-freebsd-boot-1-cc";
+        stdenvNoCC = prevStage.stdenv;
+        inherit (prevStage.freebsd) libc;
+        inherit (prevStage) gnugrep coreutils;
+        propagateDoc = false;
+        nativeTools = false;
+        nativeLibc = false;
+        cc = prevStage.gcc-unwrapped;
+        bintools = import ../../build-support/bintools-wrapper {
+          inherit lib;
+          stdenvNoCC = prevStage.stdenv;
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
+        fetchurl = prevStage.fetchurl;
+        freebsd = super.freebsd.overrideScope (self': super': {
+          boot-install = prevStage.coreutils;
+          #curl = bootstrap-tools;
+        });
+      };
+      preHook = ''
+          export NIX_ENFORCE_PURITY="''${NIX_ENFORCE_PURITY-1}"
+          export NIX_ENFORCE_NO_NATIVE="''${NIX_ENFORCE_NO_NATIVE-1}"
+        '';
+    };
+  })
 ]
diff --git a/pkgs/stdenv/freebsd/unpack-source.sh b/pkgs/stdenv/freebsd/unpack-source.sh
index 18bdc17edb1e..aa5e89f05c2d 100644
--- a/pkgs/stdenv/freebsd/unpack-source.sh
+++ b/pkgs/stdenv/freebsd/unpack-source.sh
@@ -17,7 +17,7 @@ _FreeBSDUnpackSource() {
         # We can't preserve hardlinks because they may have been
         # introduced by store optimization, which might break things
         # in the build.
-        freebsd-cp -a -- "$fn" "$destination"
+        bsdcp -a -- "$fn" "$destination"
         chmod -R +w "$destination"
 
     else
diff --git a/pkgs/tools/archivers/gnutar/default.nix b/pkgs/tools/archivers/gnutar/default.nix
index 331d977147b2..08df92007a68 100644
--- a/pkgs/tools/archivers/gnutar/default.nix
+++ b/pkgs/tools/archivers/gnutar/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchurl, autoreconfHook, acl, libintl }:
+{ lib, stdenv, fetchurl, autoreconfHook, acl, libintl, libiconv }:
 
 # Note: this package is used for bootstrapping fetchurl, and thus
 # cannot use fetchpatch! All mutable patches (generated by GitHub or
@@ -36,7 +36,9 @@ stdenv.mkDerivation rec {
   #  "_libintl_textdomain", referenced from:
   #    _main in tar.o
   #  ld: symbol(s) not found for architecture x86_64
-  buildInputs = lib.optional stdenv.isLinux acl ++ lib.optional stdenv.isDarwin libintl;
+  buildInputs = lib.optional stdenv.isLinux acl
+  ++ lib.optional stdenv.isDarwin libintl
+  ++ lib.optional stdenv.isFreeBSD libiconv;
 
   # May have some issues with root compilation because the bootstrap tool
   # cannot be used as a login shell for now.
diff --git a/pkgs/top-level/unixtools.nix b/pkgs/top-level/unixtools.nix
index 40faa7642129..ed22544bfa00 100644
--- a/pkgs/top-level/unixtools.nix
+++ b/pkgs/top-level/unixtools.nix
@@ -54,14 +54,17 @@ let
     arp = {
       linux = pkgs.nettools;
       darwin = pkgs.darwin.network_cmds;
+      freebsd = pkgs.freebsd.utils;
     };
     col = {
       linux = pkgs.util-linux;
       darwin = pkgs.darwin.text_cmds;
+      freebsd = pkgs.freebsd.utils;
     };
     column = {
       linux = pkgs.util-linux;
       darwin = pkgs.darwin.text_cmds;
+      freebsd = pkgs.freebsd.utils;
     };
     eject = {
       linux = pkgs.util-linux;
@@ -70,97 +73,121 @@ let
       linux = if stdenv.hostPlatform.libc == "glibc" then pkgs.stdenv.cc.libc
               else pkgs.netbsd.getconf;
       darwin = pkgs.darwin.system_cmds;
+      freebsd = pkgs.freebsd.utils;
     };
     getent = {
       linux = if stdenv.hostPlatform.libc == "glibc" then pkgs.stdenv.cc.libc.getent
               else pkgs.netbsd.getent;
       darwin = pkgs.netbsd.getent;
+      freebsd = pkgs.freebsd.utils;
     };
     getopt = {
       linux = pkgs.util-linux;
       darwin = pkgs.getopt;
+      freebsd = pkgs.freebsd.utils;
     };
     fdisk = {
       linux = pkgs.util-linux;
       darwin = pkgs.darwin.diskdev_cmds;
+      freebsd = pkgs.freebsd.utils;
     };
     fsck = {
       linux = pkgs.util-linux;
       darwin = pkgs.darwin.diskdev_cmds;
+      freebsd = pkgs.freebsd.utils;
     };
     hexdump = {
       linux = pkgs.util-linux;
       darwin = pkgs.darwin.shell_cmds;
+      freebsd = pkgs.freebsd.utils;
     };
     hostname = {
       linux = pkgs.nettools;
       darwin = pkgs.darwin.shell_cmds;
+      freebsd = pkgs.freebsd.utils;
     };
     ifconfig = {
       linux = pkgs.nettools;
       darwin = pkgs.darwin.network_cmds;
+      freebsd = pkgs.freebsd.utils;
     };
     killall = {
       linux = pkgs.psmisc;
       darwin = pkgs.darwin.shell_cmds;
+      freebsd = pkgs.freebsd.utils;
     };
     locale = {
       linux = pkgs.glibc;
       darwin = pkgs.darwin.adv_cmds;
+      freebsd = pkgs.freebsd.utils;
     };
     logger = {
       linux = pkgs.util-linux;
+      freebsd = pkgs.freebsd.utils;
     };
     more = {
       linux = pkgs.util-linux;
       darwin = more_compat;
+      freebsd = pkgs.freebsd.utils;
     };
     mount = {
       linux = pkgs.util-linux;
       darwin = pkgs.darwin.diskdev_cmds;
+      freebsd = pkgs.freebsd.utils;
     };
     netstat = {
       linux = pkgs.nettools;
       darwin = pkgs.darwin.network_cmds;
+      freebsd = pkgs.freebsd.utils;
     };
     ping = {
       linux = pkgs.iputils;
       darwin = pkgs.darwin.network_cmds;
+      freebsd = pkgs.freebsd.utils;
     };
     ps = {
       linux = pkgs.procps;
       darwin = pkgs.darwin.ps;
+      freebsd = pkgs.freebsd.utils;
     };
     quota = {
       linux = pkgs.linuxquota;
       darwin = pkgs.darwin.diskdev_cmds;
+      freebsd = pkgs.freebsd.utils;
     };
     route = {
       linux = pkgs.nettools;
       darwin = pkgs.darwin.network_cmds;
+      freebsd = pkgs.freebsd.utils;
     };
     script = {
       linux = pkgs.util-linux;
       darwin = pkgs.darwin.shell_cmds;
+      freebsd = pkgs.freebsd.utils;
     };
     sysctl = {
       linux = pkgs.procps;
       darwin = pkgs.darwin.system_cmds;
+      freebsd = pkgs.freebsd.utils;
     };
     top = {
       linux = pkgs.procps;
       darwin = pkgs.darwin.top;
+      freebsd = pkgs.freebsd.utils;
     };
     umount = {
       linux = pkgs.util-linux;
       darwin = pkgs.darwin.diskdev_cmds;
+      freebsd = pkgs.freebsd.utils;
     };
     whereis = {
       linux = pkgs.util-linux;
       darwin = pkgs.darwin.shell_cmds;
+      freebsd = pkgs.freebsd.utils;
     };
     wall = {
       linux = pkgs.util-linux;
+      freebsd = pkgs.freebsd.utils;
     };
     watch = {
       linux = pkgs.procps;
@@ -168,14 +195,17 @@ let
       # watch is the only command from procps that builds currently on
       # Darwin. Unfortunately no other implementations exist currently!
       darwin = pkgs.callPackage ../os-specific/linux/procps-ng {};
+      freebsd = pkgs.freebsd.utils;
     };
     write = {
       linux = pkgs.util-linux;
       darwin = pkgs.darwin.basic_cmds;
+      freebsd = pkgs.freebsd.utils;
     };
     xxd = {
       linux = pkgs.vim;
       darwin = pkgs.vim;
+      freebsd = pkgs.freebsd.utils;
     };
   };
 
