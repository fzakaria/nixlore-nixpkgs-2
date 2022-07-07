From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 010/100] sbcl_2_2_6: init at 2.2.6
Date: Thu, 07 Jul 2022 05:21:48 +0000
Message-ID: <180424.patch.7a1c2f780887@nixpkgs.nixlore.dev>
In-Reply-To: <180424@nixpkgs.nixlore.dev>
References: <180424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180424/commits/7a1c2f78088726c000ccc87e511c9dc5a4eb34ae
X-GitHub-Login: IceCodeNew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/sbcl/2.2.6.nix  |  4 ++++
 pkgs/development/compilers/sbcl/common.nix | 15 +++++++++++++--
 pkgs/top-level/all-packages.nix            |  1 +
 3 files changed, 18 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/development/compilers/sbcl/2.2.6.nix

diff --git a/pkgs/development/compilers/sbcl/2.2.6.nix b/pkgs/development/compilers/sbcl/2.2.6.nix
new file mode 100644
index 000000000000..6fb24da6abe5
--- /dev/null
+++ b/pkgs/development/compilers/sbcl/2.2.6.nix
@@ -0,0 +1,4 @@
+import ./common.nix {
+  version = "2.2.6";
+  sha256 = "sha256-PiMEjI+oJvuRMiC+sqw2l9vFwM3y6J/tjbOe0XEjBKA=";
+}
diff --git a/pkgs/development/compilers/sbcl/common.nix b/pkgs/development/compilers/sbcl/common.nix
index 7b28425af771..3a774754a6cd 100644
--- a/pkgs/development/compilers/sbcl/common.nix
+++ b/pkgs/development/compilers/sbcl/common.nix
@@ -1,6 +1,6 @@
 { version, sha256 }:
 
-{ lib, stdenv, fetchurl, fetchpatch, writeText, sbclBootstrap
+{ lib, stdenv, fetchurl, fetchpatch, writeText, sbclBootstrap, zstd
 , sbclBootstrapHost ? "${sbclBootstrap}/bin/sbcl --disable-debugger --no-userinit --no-sysinit"
 , threadSupport ? (stdenv.hostPlatform.isx86 || "aarch64-linux" == stdenv.hostPlatform.system || "aarch64-darwin" == stdenv.hostPlatform.system)
 , linkableRuntime ? stdenv.hostPlatform.isx86
@@ -9,6 +9,7 @@
   # Note that the created binaries still need `patchelf --set-interpreter ...`
   # to get rid of ${glibc} dependency.
 , purgeNixReferences ? false
+, coreCompression ? lib.versionAtLeast version "2.2.6"
 , texinfo
 }:
 
@@ -21,7 +22,8 @@ stdenv.mkDerivation rec {
     inherit sha256;
   };
 
-  buildInputs = [texinfo];
+  nativeBuildInputs = [ texinfo ];
+  buildInputs = lib.optionals coreCompression [ zstd ];
 
   patches = lib.optional
     (lib.versionAtLeast version "2.1.2" && lib.versionOlder version "2.1.8")
@@ -38,6 +40,14 @@ stdenv.mkDerivation rec {
         url = "https://bugs.launchpad.net/sbcl/+bug/1980570/+attachment/5600916/+files/0001-src-runtime-fix-fno-common-build-on-darwin.patch";
         sha256 = "0avpwgjdaxxdpq8pfvv9darfn4ql5dgqq7zaf3nmxnvhh86ngzij";
       })
+  ] ++ lib.optionals (version == "2.2.6") [
+    # Take contrib blocklist into account for doc generation.  This fixes sbcl
+    # build on aarch64, because the docs Makefile tries to require sb-simd,
+    # which is blocked in that platform.
+    (fetchpatch {
+      url = "https://github.com/sbcl/sbcl/commit/f88989694200a5192fb68047d43d0500b2165f7b.patch";
+      sha256 = "sha256-MXEsK46RARPmB2WBPcrmZk6ArliU8DgHw73x9+/QAmk=";
+    })
   ];
 
   postPatch = ''
@@ -85,6 +95,7 @@ stdenv.mkDerivation rec {
   enableFeatures = with lib;
     optional threadSupport "sb-thread" ++
     optional linkableRuntime "sb-linkable-runtime" ++
+    optional coreCompression "sb-core-compression" ++
     optional stdenv.isAarch32 "arm";
 
   disableFeatures = with lib;
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ed03cb2a9aaa..9b42841434c9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14173,6 +14173,7 @@ with pkgs;
   sbcl_2_1_10 = callPackage ../development/compilers/sbcl/2.1.10.nix {};
   sbcl_2_1_11 = callPackage ../development/compilers/sbcl/2.1.11.nix {};
   sbcl_2_2_4 = callPackage ../development/compilers/sbcl/2.2.4.nix {};
+  sbcl_2_2_6 = callPackage ../development/compilers/sbcl/2.2.6.nix {};
   sbcl = sbcl_2_2_4;
 
   roswell = callPackage ../development/tools/roswell { };
