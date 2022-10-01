From: "Alexandre Iooss" <erdnaxe@crans.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] powerline-fonts: use mkDerivation
Date: Sat, 01 Oct 2022 16:32:07 +0000
Message-ID: <193935.patch.157d3cffcf19@nixpkgs.nixlore.dev>
In-Reply-To: <193935@nixpkgs.nixlore.dev>
References: <193935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193935/commits/157d3cffcf19529c59cf10e78defae6c8b583f42
X-GitHub-Login: erdnaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/powerline-fonts/default.nix | 25 +++++++++++++--------
 1 file changed, 16 insertions(+), 9 deletions(-)

diff --git a/pkgs/data/fonts/powerline-fonts/default.nix b/pkgs/data/fonts/powerline-fonts/default.nix
index 3a2ae92c1e5a..ee5b963b6d5b 100644
--- a/pkgs/data/fonts/powerline-fonts/default.nix
+++ b/pkgs/data/fonts/powerline-fonts/default.nix
@@ -1,14 +1,20 @@
-{ lib, fetchFromGitHub }:
+{ lib, stdenv, fetchFromGitHub }:
 
-fetchFromGitHub {
-  name = "powerline-fonts-2018-11-11";
+stdenv.mkDerivation {
+  pname = "powerline-fonts";
+  version = "unstable-2018-11-11";
 
-  owner = "powerline";
-  repo = "fonts";
-  rev = "e80e3eba9091dac0655a0a77472e10f53e754bb0";
+  src = fetchFromGitHub {
+    owner = "powerline";
+    repo = "fonts";
+    rev = "e80e3eba9091dac0655a0a77472e10f53e754bb0";
+    hash = "sha256-GGfON6Z/0czCUAGxnqtndgDnaZGONFTU9/Hu4BGDHlk=";
+  };
+
+  dontConfigure = true;
+  dontBuild = true;
 
-  postFetch = ''
-    tar xf $downloadedFile --strip=1
+  installPhase = ''
     find . -name '*.otf'    -exec install -Dt $out/share/fonts/opentype {} \;
     find . -name '*.ttf'    -exec install -Dt $out/share/fonts/truetype {} \;
     find . -name '*.bdf'    -exec install -Dt $out/share/fonts/bdf      {} \;
@@ -16,7 +22,8 @@ fetchFromGitHub {
     find . -name '*.psf.gz' -exec install -Dt $out/share/consolefonts   {} \;
   '';
 
-  sha256 = "0r8p4z3db17f5p8jr7sv80nglmjxhg83ncfvwg1dszldswr0dhvr";
+  outputHashMode = "recursive";
+  outputHash = "sha256-ecMGMteNft3C49sxO9CDXVb6LEBbnyzRLe6E1cYnF2U=";
 
   meta = with lib; {
     homepage = "https://github.com/powerline/fonts";
