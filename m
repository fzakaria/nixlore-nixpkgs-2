From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] podofo: enable tests
Date: Sat, 03 Jun 2023 18:48:55 +0000
Message-ID: <235811.patch.9d31d1d616e6@nixpkgs.nixlore.dev>
In-Reply-To: <235811@nixpkgs.nixlore.dev>
References: <235811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235811/commits/9d31d1d616e64c27f19b33c1d9fcb3842f516b35
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/podofo/default.nix | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/podofo/default.nix b/pkgs/development/libraries/podofo/default.nix
index 92231718c261..e23f552ee99c 100644
--- a/pkgs/development/libraries/podofo/default.nix
+++ b/pkgs/development/libraries/podofo/default.nix
@@ -14,6 +14,7 @@
 , openssl
 , pkg-config
 , zlib
+, catch2
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -24,9 +25,15 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "podofo";
     repo = "podofo";
     rev = finalAttrs.version;
-    hash = "sha256-Z9mVAo2dITEtTdqA2sftaLZSCiTbGS02RYxfNcEwd1c=";
+    hash = "sha256-W61ufT/YT8DLVpGM2ai7ZFE6mR+vassyK8Ool/nAfU4=";
+    fetchSubmodules = true;  # includes test data
   };
 
+  prePatch = ''
+    # remove any possibility it may try to use these
+    rm -r extern/deps
+  '';
+
   outputs = [ "out" "dev" "lib" ];
 
   nativeBuildInputs = [
@@ -50,6 +57,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   cmakeFlags = [
     "-DPODOFO_BUILD_STATIC=${if stdenv.hostPlatform.isStatic then "ON" else "OFF"}"
+    "-DPODOFO_BUILD_TEST=${if finalAttrs.finalPackage.doCheck then "ON" else "OFF"}"
     "-DCMAKE_BUILD_WITH_INSTALL_NAME_DIR=ON"
   ];
 
@@ -57,6 +65,9 @@ stdenv.mkDerivation (finalAttrs: {
     moveToOutput lib "$lib"
   '';
 
+  doCheck = true;
+  nativeCheckInputs = [ catch2 ];
+
   meta = {
     homepage = "https://github.com/podofo/podofo";
     description = "A library to work with the PDF file format";
