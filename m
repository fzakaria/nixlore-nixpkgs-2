From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 033/100] bsd side
Date: Tue, 12 Sep 2023 18:29:24 +0000
Message-ID: <254801.patch.d417872fd6ec@nixpkgs.nixlore.dev>
In-Reply-To: <254801@nixpkgs.nixlore.dev>
References: <254801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254801/commits/d417872fd6ec777423f98cc6cac4c4ab1610625f
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../os-specific/bsd/freebsd/bmake-minimal.nix |  2 +
 pkgs/os-specific/bsd/freebsd/include.nix      |  4 +-
 pkgs/os-specific/bsd/freebsd/libc.nix         |  2 +-
 pkgs/os-specific/bsd/freebsd/tsort.nix        |  2 +-
 .../bootstrap-files/bootstrapFiles.nix        | 38 +++++++++----------
 pkgs/stdenv/freebsd/default.nix               |  7 +++-
 6 files changed, 29 insertions(+), 26 deletions(-)

diff --git a/pkgs/os-specific/bsd/freebsd/bmake-minimal.nix b/pkgs/os-specific/bsd/freebsd/bmake-minimal.nix
index 0270b704a544..ef4934171c08 100644
--- a/pkgs/os-specific/bsd/freebsd/bmake-minimal.nix
+++ b/pkgs/os-specific/bsd/freebsd/bmake-minimal.nix
@@ -46,6 +46,8 @@ mkDerivation {
       --replace 'MK_host_egacy= yes' 'MK_host_egacy= no'
   '';
 
+  configureFlags = ["--with-filemon=no"];
+
   buildPhase = ''
     runHook preBuild
 
diff --git a/pkgs/os-specific/bsd/freebsd/include.nix b/pkgs/os-specific/bsd/freebsd/include.nix
index d5f188f1d485..0a37f156eca8 100644
--- a/pkgs/os-specific/bsd/freebsd/include.nix
+++ b/pkgs/os-specific/bsd/freebsd/include.nix
@@ -17,8 +17,8 @@ mkDerivation {
     buildPackages.mandoc buildPackages.groff /*nbperf*/ buildFreebsd.rpcgen
 
     # HACK use NetBSD's for now
-    buildPackages.netbsd.mtree
-    #mtree
+    #buildPackages.netbsd.mtree
+    mtree
   ];
 
   patches = [
diff --git a/pkgs/os-specific/bsd/freebsd/libc.nix b/pkgs/os-specific/bsd/freebsd/libc.nix
index 96a69ef1ed9a..17a2bc3affde 100644
--- a/pkgs/os-specific/bsd/freebsd/libc.nix
+++ b/pkgs/os-specific/bsd/freebsd/libc.nix
@@ -72,7 +72,7 @@ mkDerivation rec {
 
   nativeBuildInputs = [
     buildPackages.bsdSetupHook buildFreebsd.freebsdSetupHook
-    buildFreebsd.bmake
+    buildFreebsd.bmakeMinimal
     buildFreebsd.install
 
     buildPackages.flex buildPackages.byacc buildFreebsd.gencat buildFreebsd.rpcgen
diff --git a/pkgs/os-specific/bsd/freebsd/tsort.nix b/pkgs/os-specific/bsd/freebsd/tsort.nix
index 5c6a84f4c87b..3e6576079bac 100644
--- a/pkgs/os-specific/bsd/freebsd/tsort.nix
+++ b/pkgs/os-specific/bsd/freebsd/tsort.nix
@@ -1,7 +1,7 @@
 { mkDerivation, buildPackages, buildFreebsd, lib, hostVersion, ... }:
 mkDerivation {
   path = "usr.bin/tsort";
-  extraPaths = ["sys/conf/newvers.sh" "sys/sys/param.h"];  # TODO this was added to fix a error which appeared but may be spurious
+  extraPaths = [];
   makeFlags = [
     "STRIP=-s" # flag to install, not command
   ] ++ lib.optionals (hostVersion == "freebsd14") [
diff --git a/pkgs/stdenv/freebsd/bootstrap-files/bootstrapFiles.nix b/pkgs/stdenv/freebsd/bootstrap-files/bootstrapFiles.nix
index c8d7779bed32..375ab2755870 100644
--- a/pkgs/stdenv/freebsd/bootstrap-files/bootstrapFiles.nix
+++ b/pkgs/stdenv/freebsd/bootstrap-files/bootstrapFiles.nix
@@ -11,24 +11,24 @@ in
     static.patchelf
   ] ++ (with pkgs; [
     # dynamic programs
-    iconv
-    bash
-    patch
-    diffutils
-    coreutils
-    findutils
-    gnutar
-    gawk
-    gnumake
-    gnugrep
-    gnused
-    gzip
-    bzip2
-    xz
-    (lib.getBin curl)
-    binutils-unwrapped
-    llvmPackages_16.clang-unwrapped
-    (runCommand "bsdcp" {} "mkdir -p $out/bin; cp ${freebsd.cp}/bin/cp $out/bin/bsdcp")
+    bash                 # shell
+    patch                # build dependency
+    diffutils            # build dependency
+    coreutils            # build dependency
+    findutils            # build dependency
+    gawk                 # build dependency
+    gnumake              # build dependency
+    gnugrep              # build dependency
+    gnused               # build dependency
+    gnutar               # unpack dependency
+    gzip                 # unpack dependency
+    bzip2                # unpack dependency
+    xz                   # unpack dependency
+    (lib.getBin curl)    # unpack dependency and git dependency
+    iconv                # git dependency
+    binutils-unwrapped   # stdenv dependency
+    llvmPackages_16.clang-unwrapped  # stdenv dependency
+    (runCommand "bsdcp" {} "mkdir -p $out/bin; cp ${freebsd.cp}/bin/cp $out/bin/bsdcp")  # stdenv dependency
 
     # dynamic libraries
     freebsd.libc
@@ -37,8 +37,6 @@ in
     freebsd.libcasper
     freebsd.libnv
     freebsd.libcapsicum
-    #freebsd.libcxx
-    #freebsd.libcxxrt
     libcxxrt
     zlib
     libxml2
diff --git a/pkgs/stdenv/freebsd/default.nix b/pkgs/stdenv/freebsd/default.nix
index 1c5cd3f14449..eaa15b9923ed 100644
--- a/pkgs/stdenv/freebsd/default.nix
+++ b/pkgs/stdenv/freebsd/default.nix
@@ -27,8 +27,8 @@ let inherit (localSystem) system;
         hash = "sha256-01dHQyHH4xnnMTgKgYFN2ksgXhhnub6fBrgUFSYjRJ0=";
       };
       bootstrapFiles = {
-        url = "http://192.168.1.9:8000/xs6bzm0mbxpb8p7xw8k6s9bjfj1b5ixw-x86_64-freebsd14-bootstrap-files.tar.xz";
-        hash = "sha256-56FA0IOXVLDCo1Ng70Cu91e6K8H+gct4IIyO2onDpAY=";
+        url = "http://192.168.1.9:8000/npna7h5bbgzamk2vp3fqpdnpspq1hgin-x86_64-freebsd14-bootstrap-files.tar.xz";
+        hash = "sha256-xgX5wVX6J+lSQiF12bxEggtvcTYAMIFPgeRtPzC0zKY=";
       };
     };
   };
@@ -114,8 +114,11 @@ in
         freebsd = super.freebsd.overrideScope (self': super': {
           boot-install = bootstrap-tools;
           install = bootstrap-tools;
+          iconv = bootstrap-tools;
         });
         curl = bootstrap-tools;
+        cacert = bootstrap-tools;
+        iconv = bootstrap-tools;
       };
       preHook = ''
           export NIX_ENFORCE_PURITY="''${NIX_ENFORCE_PURITY-1}"
