From: =?utf-8?q?Fabi=C3=A1n_Heredia_Montiel?= <fabianhjr@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kotlin-native: improve packaging
Date: Wed, 27 Jul 2022 05:20:13 +0000
Message-ID: <183062.patch.8f35355b9bb3@nixpkgs.nixlore.dev>
In-Reply-To: <183062@nixpkgs.nixlore.dev>
References: <183062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183062/commits/8f35355b9bb36f8ffb7fe7f7908a3ad9f7dbc39e
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/kotlin/native.nix | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/kotlin/native.nix b/pkgs/development/compilers/kotlin/native.nix
index dedfaa41d2e7..106cdfaf2712 100644
--- a/pkgs/development/compilers/kotlin/native.nix
+++ b/pkgs/development/compilers/kotlin/native.nix
@@ -1,8 +1,11 @@
 { lib
 , stdenv
 , fetchurl
-, jre
+, autoPatchelfHook
 , makeWrapper
+, libclang
+, jre
+, zlib
 }:
 
 stdenv.mkDerivation rec {
@@ -30,7 +33,10 @@ stdenv.mkDerivation rec {
       hash = getHash getArch;
     };
 
+  buildInputs = [ libclang stdenv.cc.cc.lib zlib ];
+
   nativeBuildInputs = [
+    autoPatchelfHook
     jre
     makeWrapper
   ];
@@ -38,9 +44,12 @@ stdenv.mkDerivation rec {
   installPhase = ''
     runHook preInstall
 
-    mkdir -p $out
+    mkdir -p $out/bin
+    mkdir -p $out/lib/kotlin-native
     rm bin/kotlinc
-    mv * $out
+    mv bin/* $out/bin/
+    rmdir bin
+    mv *     $out/lib/kotlin-native/
 
     runHook postInstall
   '';
