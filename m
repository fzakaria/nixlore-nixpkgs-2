From: "Joachim Breitner" <mail@joachim-breitner.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] Use finalAttrs
Date: Sat, 18 Feb 2023 21:49:43 +0000
Message-ID: <217012.patch.f687f0bfa343@nixpkgs.nixlore.dev>
In-Reply-To: <217012@nixpkgs.nixlore.dev>
References: <217012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217012/commits/f687f0bfa34354799dab9dc2470c086ac8b6e9a2
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c2e0e8b44398abf6a3b3d530977dedd2965617c4)
---
 pkgs/tools/graphics/ploticus/default.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/tools/graphics/ploticus/default.nix b/pkgs/tools/graphics/ploticus/default.nix
index 085c56cd5abe..cecdce184dad 100644
--- a/pkgs/tools/graphics/ploticus/default.nix
+++ b/pkgs/tools/graphics/ploticus/default.nix
@@ -8,10 +8,9 @@
 , gd
 , freetype
 , runCommand
-, ploticus
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: rec {
   pname = "ploticus";
   version = "2.42";
 
@@ -64,10 +63,12 @@ stdenv.mkDerivation rec {
   '';
 
   passthru.tests = {
-    simple = runCommand "${pname}-test" {} ''
+    simple = runCommand "${pname}-prefab-test" {
+      buildInputs = [ finalAttrs.finalPackage ];
+    } ''
       # trivial test to see if the prefab path munging works
       mkdir $out/
-      ${ploticus}/bin/pl pl -prefab scat inlinedata="A 1 2" x=2 y=3 -png -o $out/out.png
+      pl -prefab scat inlinedata="A 1 2" x=2 y=3 -png -o $out/out.png
     '';
   };
 
@@ -86,4 +87,4 @@ stdenv.mkDerivation rec {
     homepage = "http://ploticus.sourceforge.net/";
     platforms = with platforms; linux ++ darwin;
   };
-}
+})
