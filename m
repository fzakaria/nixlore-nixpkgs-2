From: "Ferran Pujol Camins" <ferranpujolcamins@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] chromaprint: fix derivation
Date: Tue, 15 Sep 2020 17:42:20 +0000
Message-ID: <98057.patch.3a5b71b76e6a@nixpkgs.nixlore.dev>
In-Reply-To: <98057@nixpkgs.nixlore.dev>
References: <98057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98057/commits/3a5b71b76e6a959c1e71a7c323e4b65bc932de2e
X-GitHub-Login: ferranlala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/chromaprint/default.nix | 14 ++++----------
 1 file changed, 4 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/libraries/chromaprint/default.nix b/pkgs/development/libraries/chromaprint/default.nix
index 8907e64d5d61..12f844aa5958 100644
--- a/pkgs/development/libraries/chromaprint/default.nix
+++ b/pkgs/development/libraries/chromaprint/default.nix
@@ -1,7 +1,6 @@
-{ lib, stdenv, fetchurl, cmake, boost, ffmpeg, zlib }:
+{ lib, stdenv, fetchurl, cmake, boost, ffmpeg, darwin, zlib }:
 
-let frameworks = (import <nixpkgs> {}).darwin.apple_sdk.frameworks;
-in stdenv.mkDerivation rec {
+stdenv.mkDerivation rec {
   pname = "chromaprint";
   version = "1.5.0";
 
@@ -12,13 +11,8 @@ in stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ cmake ];
 
-  darwinInputs = [
-    frameworks.Accelerate
-    frameworks.CoreGraphics
-    frameworks.CoreVideo
-    zlib
-    ];
-  buildInputs = [ boost ffmpeg ] ++ lib.optional stdenv.isDarwin darwinInputs;
+  buildInputs = [ boost ffmpeg ] ++ lib.optionals stdenv.isDarwin
+    (with darwin.apple_sdk.frameworks; [Accelerate CoreGraphics CoreVideo zlib]);
 
   cmakeFlags = [ "-DBUILD_EXAMPLES=ON" "-DBUILD_TOOLS=ON" ];
 
