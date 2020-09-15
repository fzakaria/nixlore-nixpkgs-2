From: "Ferran Pujol Camins" <ferranpujolcamins@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] chromaprint: add darwin compatibility
Date: Tue, 15 Sep 2020 17:42:19 +0000
Message-ID: <98057.patch.52396b5542fb@nixpkgs.nixlore.dev>
In-Reply-To: <98057@nixpkgs.nixlore.dev>
References: <98057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98057/commits/52396b5542fbd28a26ad0ccd548ceee06f31d55a
X-GitHub-Login: ferranlala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/libraries/chromaprint/default.nix | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/chromaprint/default.nix b/pkgs/development/libraries/chromaprint/default.nix
index 4702d67a01f2..8907e64d5d61 100644
--- a/pkgs/development/libraries/chromaprint/default.nix
+++ b/pkgs/development/libraries/chromaprint/default.nix
@@ -1,6 +1,7 @@
-{ stdenv, fetchurl, cmake, boost, ffmpeg }:
+{ lib, stdenv, fetchurl, cmake, boost, ffmpeg, zlib }:
 
-stdenv.mkDerivation rec {
+let frameworks = (import <nixpkgs> {}).darwin.apple_sdk.frameworks;
+in stdenv.mkDerivation rec {
   pname = "chromaprint";
   version = "1.5.0";
 
@@ -11,7 +12,13 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ cmake ];
 
-  buildInputs = [ boost ffmpeg ];
+  darwinInputs = [
+    frameworks.Accelerate
+    frameworks.CoreGraphics
+    frameworks.CoreVideo
+    zlib
+    ];
+  buildInputs = [ boost ffmpeg ] ++ lib.optional stdenv.isDarwin darwinInputs;
 
   cmakeFlags = [ "-DBUILD_EXAMPLES=ON" "-DBUILD_TOOLS=ON" ];
 
@@ -20,6 +27,6 @@ stdenv.mkDerivation rec {
     description = "AcoustID audio fingerprinting library";
     maintainers = with maintainers; [ ehmry ];
     license = licenses.lgpl21Plus;
-    platforms = platforms.linux;
+    platforms = platforms.unix;
   };
 }
