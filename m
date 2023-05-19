From: "Philipp Schuster" <phip1611@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] XXX wip: linux: enable Rust (rust-for-linux) in kernel builds
Date: Fri, 19 May 2023 17:15:01 +0000
Message-ID: <232861.patch.575a6908b99d@nixpkgs.nixlore.dev>
In-Reply-To: <232861@nixpkgs.nixlore.dev>
References: <232861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232861/commits/575a6908b99d9256edfa222ac289705f3a27bfc0
X-GitHub-Login: phip1611
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit enables `pkgs.linuxKernel.manualConfig` to build kernels that have
set CONFIG_RUST=y. For this, it requries rustc and rust-bindgen in path.

To debug problems such as that the kernel build silently removes the
CONFIG_RUST=y option, it is useful to add `make LLVM=1 rustavailable && exit 1`
to the postPatch step and view the result.
---
 pkgs/os-specific/linux/kernel/manual-config.nix | 17 ++++++++++++++---
 1 file changed, 14 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/manual-config.nix b/pkgs/os-specific/linux/kernel/manual-config.nix
index 656ca7086311..20cbf20e775d 100644
--- a/pkgs/os-specific/linux/kernel/manual-config.nix
+++ b/pkgs/os-specific/linux/kernel/manual-config.nix
@@ -1,5 +1,5 @@
 { lib, stdenv, buildPackages, runCommand, nettools, bc, bison, flex, perl, rsync, gmp, libmpc, mpfr, openssl
-, libelf, cpio, elfutils, zstd, python3Minimal, zlib, pahole
+, libelf, cpio, elfutils, zstd, python3Minimal, zlib, pahole, rustc, rust-bindgen
 , fetchpatch
 }:
 
@@ -65,6 +65,8 @@ let
     pahole
     perl
     libelf
+    rustc
+    rust-bindgen
     # module makefiles often run uname commands to find out the kernel version
     (buildPackages.deterministic-uname.override { inherit modDirVersion; })
   ] ++ optional (lib.versionAtLeast version "5.13") zstd;
@@ -100,7 +102,9 @@ stdenv.mkDerivation ({
   inherit version src;
 
   depsBuildBuild = [ buildPackages.stdenv.cc ];
-  nativeBuildInputs = [ perl bc nettools openssl rsync gmp libmpc mpfr zstd python3Minimal ]
+  nativeBuildInputs = [
+      perl bc nettools openssl rsync gmp libmpc mpfr zstd python3Minimal rustc rust-bindgen
+    ]
       ++ optional  (kernelConf.target == "uImage") buildPackages.ubootTools
       ++ optional  (lib.versionOlder version "5.8") libelf
       ++ optionals (lib.versionAtLeast version "4.16") [ bison flex ]
@@ -139,6 +143,10 @@ stdenv.mkDerivation ({
   '';
 
   postPatch = ''
+    echo "WWAAAAAAAAAAAAAAAH"
+    make LLVM=1 rustavailable
+    # exit 1
+
     sed -i Makefile -e 's|= depmod|= ${buildPackages.kmod}/bin/depmod|'
 
     # fixup for pre-5.4 kernels using the $(cd $foo && /bin/pwd) pattern
@@ -301,7 +309,10 @@ stdenv.mkDerivation ({
       else "install"))
   ];
 
-  postInstall = optionalString isModular ''
+  postInstall = ''
+    mkdir -p $out
+    cp .config $out/.config
+    '' + optionalString isModular ''
     if [ -z "''${dontStrip-}" ]; then
       installFlagsArray+=("INSTALL_MOD_STRIP=1")
     fi
