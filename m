From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] squash! rkvm: init at ...
Date: Sun, 03 Jan 2021 07:18:49 +0000
Message-ID: <108288.patch.63d441d6689e@nixpkgs.nixlore.dev>
In-Reply-To: <108288@nixpkgs.nixlore.dev>
References: <108288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108288/commits/63d441d6689e1b4ba8a9413ee2fcd8e5b10da532
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Alyssa Ross <hi@alyssa.is>
---
 pkgs/applications/misc/rkvm/default.nix | 21 ++++++++++++---------
 1 file changed, 12 insertions(+), 9 deletions(-)

diff --git a/pkgs/applications/misc/rkvm/default.nix b/pkgs/applications/misc/rkvm/default.nix
index 6e7914eca934..6244d47be2ca 100644
--- a/pkgs/applications/misc/rkvm/default.nix
+++ b/pkgs/applications/misc/rkvm/default.nix
@@ -1,5 +1,6 @@
-{ stdenv, rustPlatform, fetchFromGitHub
-, pkg-config, libevdev, openssl, llvmPackages_latest, linuxHeaders }:
+{ stdenv, lib, rustPlatform, fetchFromGitHub
+, pkg-config, libevdev, openssl, llvmPackages, linuxHeaders
+}:
 
 rustPlatform.buildRustPackage rec {
   pname = "rkvm-unstable";
@@ -14,15 +15,17 @@ rustPlatform.buildRustPackage rec {
 
   cargoSha256 = "sha256-/VNnqKSPqAYXS312GaTtpl5j0uOHLfUX8u7LuEDhUTg=";
 
-  postPatch = ''
-    sed -i 's|.clang_arg("-I/usr/include/libevdev-1.0/")|.clang_arg("-I${libevdev}/include/libevdev-1.0").clang_arg("-I${linuxHeaders}/include")|g' ./input/build.rs
-  '';
-
-  nativeBuildInputs = [ pkg-config openssl llvmPackages_latest.libclang ];
-  LIBCLANG_PATH = "${llvmPackages_latest.libclang}/lib";
+  nativeBuildInputs = [ llvmPackages.clang pkg-config openssl ];
   buildInputs = [ libevdev openssl linuxHeaders ];
 
-  meta = with stdenv.lib; {
+  BINDGEN_EXTRA_CLANG_ARGS = "-I${lib.getDev libevdev}/include/libevdev-1.0";
+  LIBCLANG_PATH = "${lib.getLib llvmPackages.libclang}/lib";
+
+  # The libevdev bindings preserve comments from libev, some of which
+  # contain indentation which Cargo tries to interpret as doc tests.
+  doCheck = false;
+
+  meta = with lib; {
     description = "Virtual KVM switch for Linux machines";
     homepage = "https://github.com/htrefil/rkvm";
     license = licenses.mit;
