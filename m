From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] wasmer: rework to use upstream build system
Date: Sat, 26 Nov 2022 11:11:54 +0000
Message-ID: <203033.patch.075c8dd98398@nixpkgs.nixlore.dev>
In-Reply-To: <203033@nixpkgs.nixlore.dev>
References: <203033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203033/commits/075c8dd98398a8934ad5154117254ba13ec7a28b
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../interpreters/wasmer/default.nix           | 57 +++++++++++--------
 1 file changed, 34 insertions(+), 23 deletions(-)

diff --git a/pkgs/development/interpreters/wasmer/default.nix b/pkgs/development/interpreters/wasmer/default.nix
index c6786852b76e..4b11349c76c5 100644
--- a/pkgs/development/interpreters/wasmer/default.nix
+++ b/pkgs/development/interpreters/wasmer/default.nix
@@ -1,7 +1,10 @@
-{ stdenv
-, lib
-, rustPlatform
+{ lib
+, stdenv
 , fetchFromGitHub
+, fetchpatch
+, rustPlatform
+, nodejs
+, jq
 , llvmPackages
 , libffi
 , libxml2
@@ -9,10 +12,9 @@
 , SystemConfiguration
 , Security
 , withLLVM ? !stdenv.isDarwin
-, withSinglepass ? !(stdenv.isDarwin && stdenv.isx86_64)
 }:
 
-rustPlatform.buildRustPackage rec {
+stdenv.mkDerivation rec {
   pname = "wasmer";
   version = "3.0.2";
 
@@ -20,12 +22,32 @@ rustPlatform.buildRustPackage rec {
     owner = "wasmerio";
     repo = pname;
     rev = "v${version}";
-    sha256 = "sha256-VCPA0/hcbagprr7Ztizkka7W5pkDPgAnqHaxQaY4H4o=";
+    hash = "sha256-os1TvqDTn+WJjX0fREFlNsd8bASdnOOvnCyAkplTVrA=";
   };
 
-  cargoSha256 = "sha256-BzDud7IQiW/LosLDliORmYS+dNG+L6PY0rGEtAmiKhU=";
+  patches = [
+    # Use cargo read-manifest instead of pkgid to get package version
+    # https://github.com/wasmerio/wasmer/pull/3380
+    (fetchpatch {
+      url = "https://github.com/wasmerio/wasmer/commit/f2118b3aefe73af20c447e71fa9ca50ffaf96018.patch";
+      hash = "sha256-4HkjlVKWjkM3UT6UhZlXLgJYmwlIaJr8fVyOFvIckYE=";
+    })
+  ];
 
-  nativeBuildInputs = [ rustPlatform.bindgenHook ];
+  cargoDeps = rustPlatform.fetchCargoTarball {
+    inherit src;
+    hash = "sha256-MUlwhf8MOcXAysKtVotvafovGpBt4Z4ctHDKZRCUPxM=";
+  };
+
+  nativeBuildInputs = [
+    nodejs
+    jq
+  ] ++ (with rustPlatform; [
+    rust.rustc
+    rust.cargo
+    cargoSetupHook
+    bindgenHook
+  ]);
 
   buildInputs = lib.optionals withLLVM [
     llvmPackages.llvm
@@ -39,23 +61,12 @@ rustPlatform.buildRustPackage rec {
 
   LLVM_SYS_120_PREFIX = lib.optionalString withLLVM llvmPackages.llvm.dev;
 
-  # check references to `compiler_features` in Makefile on update
-  buildFeatures = checkFeatures ++ [
-    "webc_runner"
+  makeFlags = [
+    "DESTDIR=$(out)"
+    "WASMER_INSTALL_PREFIX=$(out)"
+    "ENABLE_LLVM=${builtins.toString withLLVM}"
   ];
 
-  checkFeatures = [
-    "cranelift"
-    "wasmer-artifact-create"
-    "static-artifact-create"
-    "wasmer-artifact-load"
-    "static-artifact-load"
-  ]
-  ++ lib.optional withLLVM "llvm"
-  ++ lib.optional withSinglepass "singlepass";
-
-  cargoBuildFlags = [ "--manifest-path" "lib/cli/Cargo.toml" "--bin" "wasmer" ];
-
   meta = with lib; {
     description = "The Universal WebAssembly Runtime";
     longDescription = ''
