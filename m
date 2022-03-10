From: "marius david" <marius@mariusdavid.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/24] funkin: formatted with nixfmt
Date: Thu, 10 Mar 2022 17:34:27 +0000
Message-ID: <163583.patch.9fc0519adb8b@nixpkgs.nixlore.dev>
In-Reply-To: <163583@nixpkgs.nixlore.dev>
References: <163583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163583/commits/9fc0519adb8b5fdb75f09f1243f2dba85a439129
X-GitHub-Login: marius851000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fu/funkin/package.nix | 139 ++++++++++++++++++-----------
 1 file changed, 89 insertions(+), 50 deletions(-)

diff --git a/pkgs/by-name/fu/funkin/package.nix b/pkgs/by-name/fu/funkin/package.nix
index f356f4cab7a1..34856b015420 100644
--- a/pkgs/by-name/fu/funkin/package.nix
+++ b/pkgs/by-name/fu/funkin/package.nix
@@ -1,7 +1,23 @@
-{ stdenv, lib, fetchFromGitHub, copyDesktopItems
-, haxe, haxePackages, neko, makeWrapper, imagemagick
-, alsa-lib, libpulseaudio, libGL, libX11, libXdmcp, libXext, libXi, libXinerama, libXrandr
-, makeDesktopItem
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  copyDesktopItems,
+  haxe,
+  haxePackages,
+  neko,
+  makeWrapper,
+  imagemagick,
+  alsa-lib,
+  libpulseaudio,
+  libGL,
+  libX11,
+  libXdmcp,
+  libXext,
+  libXi,
+  libXinerama,
+  libXrandr,
+  makeDesktopItem,
 }:
 
 let
@@ -106,15 +122,15 @@ let
   });
 
   jsonpatch = haxePackages.jsonpatch.overrideAttrs (old: {
-    propagatedBuildInputs = builtins.filter (x: x.pname != "thx.core") (old.propagatedBuildInputs or []) ++ [
-      thx_core
-    ];
+    propagatedBuildInputs =
+      builtins.filter (x: x.pname != "thx.core") (old.propagatedBuildInputs or [ ])
+      ++ [ thx_core ];
   });
 
   polymod = haxePackages.polymod.overrideAttrs (old: {
-    propagatedBuildInputs = builtins.filter (x: x.pname != "jsonpatch") (old.propagatedBuildInputs or []) ++ [
-      jsonpatch
-    ];
+    propagatedBuildInputs =
+      builtins.filter (x: x.pname != "jsonpatch") (old.propagatedBuildInputs or [ ])
+      ++ [ jsonpatch ];
   });
 in
 stdenv.mkDerivation rec {
@@ -129,13 +145,18 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-5VvxsEL9TA7sYdX2jJB22r+tZiwdf9FoaTxE4Q59UAY=";
   };
 
-  desktopItems = [(makeDesktopItem {
-    name = "funkin";
-    exec = "Funkin";
-    desktopName = "Friday Night Funkin";
-    categories = ["Game" "ArcadeGame"];
-    icon = "funkin";
-  })];
+  desktopItems = [
+    (makeDesktopItem {
+      name = "funkin";
+      exec = "Funkin";
+      desktopName = "Friday Night Funkin";
+      categories = [
+        "Game"
+        "ArcadeGame"
+      ];
+      icon = "funkin";
+    })
+  ];
 
   postPatch = ''
     # Real API keys are stripped from repo
@@ -150,38 +171,53 @@ stdenv.mkDerivation rec {
     EOF
   '';
 
-  nativeBuildInputs = [ haxe neko makeWrapper imagemagick copyDesktopItems ]
-  ++ (with haxePackages; [
-    # Here, in the same order as in the Project.xml file
-    hxcpp
-
-    lime
-    openfl
-    flixel
-
-    flixel-addons
-    hscript
-    flixel-ui
-    haxeui-core
-    haxeui-flixel
-    flixel-text-input
-    polymod
-    flxanimate
-    hxcodec
-    funkin.vis
-    grig.audio
-
-
-
-    format
-    hxp
-    FlxPartialSound
-    thx_core
-    thx_semver
-    json2object
-  ]);
-
-  buildInputs = [ alsa-lib libpulseaudio libGL libX11 libXdmcp libXext libXi libXinerama libXrandr ];
+  nativeBuildInputs =
+    [
+      haxe
+      neko
+      makeWrapper
+      imagemagick
+      copyDesktopItems
+    ]
+    ++ (with haxePackages; [
+      # Here, in the same order as in the Project.xml file
+      hxcpp
+
+      lime
+      openfl
+      flixel
+
+      flixel-addons
+      hscript
+      flixel-ui
+      haxeui-core
+      haxeui-flixel
+      flixel-text-input
+      polymod
+      flxanimate
+      hxcodec
+      funkin.vis
+      grig.audio
+
+      format
+      hxp
+      FlxPartialSound
+      thx_core
+      thx_semver
+      json2object
+    ]);
+
+  buildInputs = [
+    alsa-lib
+    libpulseaudio
+    libGL
+    libX11
+    libXdmcp
+    libXext
+    libXi
+    libXinerama
+    libXrandr
+  ];
 
   enableParallelBuilding = true;
 
@@ -236,7 +272,10 @@ stdenv.mkDerivation rec {
     '';
     homepage = "https://ninja-muffin24.itch.io/funkin";
     # code is asl20, but most assets are unfree
-    license = [ licenses.asl20 licenses.unfree ];
+    license = [
+      licenses.asl20
+      licenses.unfree
+    ];
     platforms = platforms.linux;
     maintainers = with maintainers; [ marius851000 ];
   };
