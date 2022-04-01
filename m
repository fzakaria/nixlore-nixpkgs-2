From: "hqurve" <hqurve@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Revert "space-cadet-pinball: fix darwin build"
Date: Fri, 01 Apr 2022 11:51:08 +0000
Message-ID: <166807.patch.00bbc3f18e95@nixpkgs.nixlore.dev>
In-Reply-To: <166807@nixpkgs.nixlore.dev>
References: <166807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166807/commits/00bbc3f18e95e69b579594a3f022cc0bce42d11e
X-GitHub-Login: hqurve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit d066c1229893851c997d2b79b5747d09ff4c0b8e.
---
 pkgs/games/space-cadet-pinball/default.nix | 13 +++----------
 pkgs/top-level/all-packages.nix            |  4 +---
 2 files changed, 4 insertions(+), 13 deletions(-)

diff --git a/pkgs/games/space-cadet-pinball/default.nix b/pkgs/games/space-cadet-pinball/default.nix
index 31df5377f1d3..312b2e32823b 100644
--- a/pkgs/games/space-cadet-pinball/default.nix
+++ b/pkgs/games/space-cadet-pinball/default.nix
@@ -1,5 +1,5 @@
 { lib, stdenv, fetchFromGitHub, fetchzip
-, cmake, SDL2, SDL2_mixer, Cocoa
+, cmake, SDL2, SDL2_mixer
 , unrar-wrapper, makeWrapper
 , fetchpatch
 }:
@@ -38,21 +38,15 @@ stdenv.mkDerivation rec {
     SDL2_mixer
     cmake
     makeWrapper
-    Cocoa
   ];
 
-  preBuild = ''
+  postInstall = ''
     mkdir -p $out/lib/SpaceCadetPinball
-    mkdir -p $out/bin
-  '';
-
-  installPhase = ''
     install ${assets}/*.{DAT,DOC,MID,BMP,INF} ${assets}/Sounds/*.WAV $out/lib/SpaceCadetPinball
 
     # Assets are loaded from the directory of the program is stored in
     # https://github.com/k4zmu2a/SpaceCadetPinball/blob/de13d4e326b2dfa8e6dfb59815c0a8b9657f942d/SpaceCadetPinball/winmain.cpp#L119
-    cp ../bin/SpaceCadetPinball $out/bin
-    cp $out/bin/SpaceCadetPinball $out/lib/SpaceCadetPinball
+    mv $out/bin/SpaceCadetPinball $out/lib/SpaceCadetPinball
     makeWrapper $out/lib/SpaceCadetPinball/SpaceCadetPinball $out/bin/SpaceCadetPinball
   '';
 
@@ -63,6 +57,5 @@ stdenv.mkDerivation rec {
     license = with licenses; [ unfree mit ];
     maintainers = [ maintainers.hqurve ];
     platforms = platforms.all;
-    mainProgram = "SpaceCadetPinball";
   };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7f0d13a25e9c..7fa2d5eb471a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -31682,9 +31682,7 @@ with pkgs;
 
   rrootage = callPackage ../games/rrootage { };
 
-  space-cadet-pinball = callPackage ../games/space-cadet-pinball {
-    inherit (darwin.apple_sdk.frameworks) Cocoa;
-  };
+  space-cadet-pinball = callPackage ../games/space-cadet-pinball { };
 
   starsector = callPackage ../games/starsector {
     openjdk = openjdk8;
