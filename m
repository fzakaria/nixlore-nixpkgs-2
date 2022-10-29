From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] cargo: add missing zlib build dependency
Date: Sat, 29 Oct 2022 06:58:20 +0000
Message-ID: <198410.patch.ab29bae3fc4e@nixpkgs.nixlore.dev>
In-Reply-To: <198410@nixpkgs.nixlore.dev>
References: <198410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198410/commits/ab29bae3fc4eaa293b1bce236dc06ffccd4bf510
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes cross-compilation.
---
 pkgs/development/compilers/rust/cargo.nix | 18 ++++++++++++++++--
 1 file changed, 16 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/rust/cargo.nix b/pkgs/development/compilers/rust/cargo.nix
index 3e6dee8350d7..14b9ac3cf354 100644
--- a/pkgs/development/compilers/rust/cargo.nix
+++ b/pkgs/development/compilers/rust/cargo.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, pkgsHostHost
+{ lib, stdenv, fetchpatch, pkgsHostHost
 , file, curl, pkg-config, python3, openssl, cmake, zlib
 , installShellFiles, makeWrapper, cacert, rustPlatform, rustc
 , libiconv, CoreFoundation, Security
@@ -8,6 +8,18 @@ rustPlatform.buildRustPackage {
   pname = "cargo";
   inherit (rustc) version src;
 
+  patches = [
+    # Update the pkg-config crate so it supports the cross-compilation
+    # environment variables exported by the pkg-config setup hook.
+    # Fortunately, the new version of the crate is already present in
+    # the vendor directory, as it was already updated for the
+    # "bootstrap" crate that implements the build system for rustc.
+    (fetchpatch {
+      url = "https://github.com/rust-lang/rust/commit/b3b6fbc8341a008347cad370af1210aa4efa3080.patch";
+      sha256 = "09xcfladpdrd7lmncai5160f47yibg5x1n9p6xsfpvh2cnaci3c5";
+    })
+  ];
+
   # the rust source tarball already has all the dependencies vendored, no need to fetch them again
   cargoVendorDir = "vendor";
   buildAndTestSubdir = "src/tools/cargo";
@@ -20,8 +32,10 @@ rustPlatform.buildRustPackage {
   # changes hash of vendor directory otherwise
   dontUpdateAutotoolsGnuConfigScripts = true;
 
+  depsBuildBuild = [ pkg-config ];
+
   nativeBuildInputs = [
-    pkg-config cmake installShellFiles makeWrapper
+    pkg-config cmake installShellFiles makeWrapper zlib
     (lib.getDev pkgsHostHost.curl)
   ];
   buildInputs = [ cacert file curl python3 openssl zlib ]
