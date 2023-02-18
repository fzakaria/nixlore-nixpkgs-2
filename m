From: "Joachim Breitner" <mail@joachim-breitner.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] Use finalAttrs
Date: Sat, 18 Feb 2023 08:42:23 +0000
Message-ID: <216926.patch.c2e0e8b44398@nixpkgs.nixlore.dev>
In-Reply-To: <216926@nixpkgs.nixlore.dev>
References: <216926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216926/commits/c2e0e8b44398abf6a3b3d530977dedd2965617c4
X-GitHub-Login: nomeata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/graphics/ploticus/default.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/tools/graphics/ploticus/default.nix b/pkgs/tools/graphics/ploticus/default.nix
index f55b23d030ac..ff1e0311f7d0 100644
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
     homepage = "https://ploticus.sourceforge.net/";
     platforms = with platforms; linux ++ darwin;
   };
-}
+})
