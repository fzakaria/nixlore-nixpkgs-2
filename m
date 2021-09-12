From: "Mark Vainomaa" <mikroskeem@mikroskeem.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] quakespasm: improve xdg desktop file, copy icons
Date: Sun, 12 Sep 2021 13:03:55 +0000
Message-ID: <137525.patch.78f11ab2ff85@nixpkgs.nixlore.dev>
In-Reply-To: <137525@nixpkgs.nixlore.dev>
References: <137525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137525/commits/78f11ab2ff8573323a2d36d7c1539c44d6c9b70f
X-GitHub-Login: mikroskeem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/quakespasm/default.nix | 19 ++++++++++++++++---
 1 file changed, 16 insertions(+), 3 deletions(-)

diff --git a/pkgs/games/quakespasm/default.nix b/pkgs/games/quakespasm/default.nix
index b44168e0d34e..0b121c3b756d 100644
--- a/pkgs/games/quakespasm/default.nix
+++ b/pkgs/games/quakespasm/default.nix
@@ -1,6 +1,6 @@
 { lib, stdenv, SDL, SDL2, fetchurl, gzip, libvorbis, libmad
 , Cocoa, CoreAudio, CoreFoundation, IOKit, OpenGL
-, copyDesktopItems, makeDesktopItem
+, copyDesktopItems, makeDesktopItem, imagemagick
 , useSDL2 ? stdenv.isDarwin # TODO: CoreAudio fails to initialize with SDL 1.x for some reason.
 }:
 
@@ -21,7 +21,10 @@ stdenv.mkDerivation rec {
     ./quakespasm-darwin-makefile-improvements.patch
   ];
 
-  nativeBuildInputs = [ copyDesktopItems ];
+  nativeBuildInputs = lib.optionals stdenv.isLinux [
+    copyDesktopItems
+    imagemagick
+  ];
   buildInputs = [
     gzip libvorbis libmad (if useSDL2 then SDL2 else SDL)
   ] ++ lib.optionals stdenv.isDarwin [
@@ -68,6 +71,12 @@ stdenv.mkDerivation rec {
       --replace '>''${EXECUTABLE_NAME}' '>quake'
     substituteInPlace $out/Applications/Quake.app/Contents/Info.plist \
       --replace '>''${PRODUCT_NAME}' '>QuakeSpasm'
+  '' + lib.optionalString stdenv.isLinux ''
+    for i in 16 24 32 48 64 128 256 512; do
+      sz="$i"x"$i"
+      convert -resize $sz ../Misc/QuakeSpasm_512.png \
+        $out/share/icons/hicolor/$sz/apps/quakespasm.png"
+    done
   '';
 
   enableParallelBuilding = true;
@@ -77,7 +86,11 @@ stdenv.mkDerivation rec {
       name = "quakespasm";
       exec = "quake";
       desktopName = "Quakespasm";
-      categories = "Game;";
+      categories = "Game;Shooter;";
+      comment = "Quake (quakespasm engine)";
+      terminal = false;
+      startupNotify = true;
+      icon = "quakespasm";
     })
   ];
 
