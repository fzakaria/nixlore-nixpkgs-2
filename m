From: "Rampoina" <rampoina@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kobodeluxe: fix high score saving Adds a wrapper script that calls the game with the scores directory fixes #29111
Date: Sat, 15 Apr 2023 15:22:46 +0000
Message-ID: <226299.patch.93caf78c6977@nixpkgs.nixlore.dev>
In-Reply-To: <226299@nixpkgs.nixlore.dev>
References: <226299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226299/commits/93caf78c6977c8cdad62607a8439e8f9de321871
X-GitHub-Login: Rampoina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/kobodeluxe/default.nix | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/games/kobodeluxe/default.nix b/pkgs/games/kobodeluxe/default.nix
index 39f7360e7742..08795588449a 100644
--- a/pkgs/games/kobodeluxe/default.nix
+++ b/pkgs/games/kobodeluxe/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchpatch, fetchurl, SDL, SDL_image, libGLU, libGL }:
+{ lib, stdenv, fetchpatch, fetchurl, SDL, SDL_image, libGLU, libGL, makeWrapper }:
 
 stdenv.mkDerivation rec {
   pname = "kobodeluxe";
@@ -9,11 +9,20 @@ stdenv.mkDerivation rec {
   };
 
   buildInputs = [ SDL SDL_image libGLU libGL ];
+  nativeBuildInputs = [ makeWrapper ];
 
   prePatch = ''
     sed -e 's/char \*tok/const char \*tok/' -i graphics/window.cpp
   '';
 
+  # We wrap the program to give it the highscore directory, otherwise the scores can't be saved
+  # because the nix store directory where the game lives is read only
+  postInstall = ''
+    wrapProgram $out/bin/${meta.mainProgram} \
+      --run "mkdir -p ~/.config/${pname}" \
+      --add-flags "-scores ~/.config/${pname}"
+  '';
+
   patches = [
     (fetchpatch { # Fixes a build failure: error const enemy kind pipe2 redeclared as different kind of symbol
       url = "https://sources.debian.org/data/main/k/${pname}/${version}-10/debian/patches/04_enemies-pipe-decl.patch";
@@ -26,6 +35,7 @@ stdenv.mkDerivation rec {
   ];
 
   meta = {
+    mainProgram = "kobodl";
     homepage = "http://olofson.net/kobodl/";
     description = "Enhanced version of Akira Higuchi's game XKobo  for Un*x systems with X11";
     license = lib.licenses.gpl2Plus;
