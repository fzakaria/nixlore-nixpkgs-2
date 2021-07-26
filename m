From: "Lucas Ransan" <lucas@ransan.tk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] ogre: 1.12.1 -> 1.12.12
Date: Mon, 26 Jul 2021 09:53:36 +0000
Message-ID: <131564.patch.0bdece261366@nixpkgs.nixlore.dev>
In-Reply-To: <131564@nixpkgs.nixlore.dev>
References: <131564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131564/commits/0bdece261366120e656e3d472a1a0821abe87285
X-GitHub-Login: luc65r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/ogre/default.nix | 39 ++++++++++++++++-----
 1 file changed, 30 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/libraries/ogre/default.nix b/pkgs/development/libraries/ogre/default.nix
index d097dc623e76..2a03ff5393d9 100644
--- a/pkgs/development/libraries/ogre/default.nix
+++ b/pkgs/development/libraries/ogre/default.nix
@@ -1,4 +1,4 @@
-{ fetchurl, stdenv, lib
+{ fetchFromGitHub, stdenv, lib
 , cmake, libGLU, libGL
 , freetype, freeimage, zziplib, xorgproto, libXrandr
 , libXaw, freeglut, libXt, libpng, boost, ois
@@ -7,19 +7,39 @@
 , unzip
 , libXrender
 , SDL2
+, pugixml
 , withNvidiaCg ? false, nvidia_cg_toolkit
-, withSamples ? false }:
+, withSamples ? false
+, withImgui ? false
+}:
 
-stdenv.mkDerivation rec {
+let
+  imgui = fetchFromGitHub {
+    owner = "ocornut";
+    repo = "imgui";
+    rev = "v1.79";
+    sha256 = "GIVhZ8Q7WebfHeKeJdVABXrTT26FOS7updncbv2LRnQ=";
+  };
+
+in stdenv.mkDerivation rec {
   pname = "ogre";
-  version = "1.12.1";
+  version = "1.12.12";
 
-  src = fetchurl {
-     url = "https://github.com/OGRECave/ogre/archive/v${version}.zip";
-     sha256 = "1iv6k0dwdzg5nnzw2mcgcl663q4f7p2kj7nhs8afnsikrzxxgsi4";
+  src = fetchFromGitHub {
+    owner = "OGRECave";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "1OyqOUaAxuHEE23Fu/Ngd06+IbPFaCQIMceirBOk/6c=";
   };
 
-  cmakeFlags = [ "-DOGRE_BUILD_DEPENDENCIES=OFF" "-DOGRE_BUILD_SAMPLES=${toString withSamples}" ]
+  preConfigure = lib.optionalString withImgui ''
+    mkdir build
+    cp -r ${imgui} build/imgui-1.79
+    chmod u+w -R build
+  '';
+
+  cmakeFlags = [ "-DOGRE_BUILD_DEPENDENCIES=OFF" "-DOGRE_BUILD_SAMPLES=${toString withSamples}"
+                  ]
     ++ map (x: "-DOGRE_BUILD_PLUGIN_${x}=on")
            ([ "BSP" "OCTREE" "PCZ" "PFX" ] ++ lib.optional withNvidiaCg "CG")
     ++ map (x: "-DOGRE_BUILD_RENDERSYSTEM_${x}=on") [ "GL" ];
@@ -34,12 +54,13 @@ stdenv.mkDerivation rec {
      libXxf86vm libICE
      libXrender
      SDL2
+     pugixml
    ] ++ lib.optional withNvidiaCg nvidia_cg_toolkit;
 
   meta = {
     description = "A 3D engine";
     homepage = "https://www.ogre3d.org/";
-    maintainers = [ lib.maintainers.raskin ];
+    maintainers = [ lib.maintainers.raskin lib.maintainers.luc65r ];
     platforms = lib.platforms.linux;
     license = lib.licenses.mit;
   };
