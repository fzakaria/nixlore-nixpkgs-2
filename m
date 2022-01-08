From: =?utf-8?q?Mustafa_=C3=87al=C4=B1=C5=9Fkan?= <muscaln@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] multimc: format
Date: Sat, 08 Jan 2022 08:53:52 +0000
Message-ID: <153967.patch.5b254c17cfe8@nixpkgs.nixlore.dev>
In-Reply-To: <153967@nixpkgs.nixlore.dev>
References: <153967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153967/commits/5b254c17cfe87af57fbca4649e19301ee81d6ff2
X-GitHub-Login: muscaln
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/multimc/default.nix | 38 +++++++++++++++++++++++++++++-----
 1 file changed, 33 insertions(+), 5 deletions(-)

diff --git a/pkgs/games/multimc/default.nix b/pkgs/games/multimc/default.nix
index 732a66ef8b41..ac6aa44254bf 100644
--- a/pkgs/games/multimc/default.nix
+++ b/pkgs/games/multimc/default.nix
@@ -1,10 +1,35 @@
-{ lib, mkDerivation, fetchFromGitHub, cmake, jdk8, jdk, zlib, file, makeWrapper, xorg, libpulseaudio, qtbase, libGL, msaClientID ? "" }:
+{ lib
+, mkDerivation
+, fetchFromGitHub
+, cmake
+, jdk8
+, jdk
+, zlib
+, file
+, makeWrapper
+, xorg
+, libpulseaudio
+, qtbase
+, libGL
+, msaClientID ? ""
+}:
 
 let
-  libpath = with xorg; lib.makeLibraryPath [ libX11 libXext libXcursor libXrandr libXxf86vm libpulseaudio libGL ];
-in mkDerivation rec {
+  gameLibraryPath = with xorg; lib.makeLibraryPath [
+    libX11
+    libXext
+    libXcursor
+    libXrandr
+    libXxf86vm
+    libpulseaudio
+    libGL
+  ];
+in
+  
+mkDerivation rec {
   pname = "multimc";
   version = "unstable-2021-09-08";
+  
   src = fetchFromGitHub {
     owner = "MultiMC";
     repo = "MultiMC5";
@@ -12,6 +37,7 @@ in mkDerivation rec {
     sha256 = "3G9QPoAbC+uVfUYR0Kq6hnxl9c2mvCzIEYGjwfarQJ8=";
     fetchSubmodules = true;
   };
+  
   nativeBuildInputs = [ cmake file makeWrapper ];
   buildInputs = [ qtbase jdk8 zlib ];
 
@@ -36,7 +62,7 @@ in mkDerivation rec {
 
     # xorg.xrandr needed for LWJGL [2.9.2, 3) https://github.com/LWJGL/lwjgl/issues/128
     wrapProgram $out/bin/multimc \
-      --set GAME_LIBRARY_PATH /run/opengl-driver/lib:${libpath} \
+      --set GAME_LIBRARY_PATH /run/opengl-driver/lib:${gameLibraryPath} \
       --prefix PATH : ${lib.makeBinPath [ xorg.xrandr ]}
   '';
 
@@ -44,7 +70,9 @@ in mkDerivation rec {
     homepage = "https://multimc.org/";
     description = "A free, open source launcher for Minecraft";
     longDescription = ''
-      Allows you to have multiple, separate instances of Minecraft (each with their own mods, texture packs, saves, etc) and helps you manage them and their associated options with a simple interface.
+      Allows you to have multiple, separate instances of
+      Minecraft (each with their own mods, texture packs, saves, etc)
+      and helps you manage them and their associated options with a simple interface.
     '';
     platforms = platforms.linux;
     license = licenses.asl20;
