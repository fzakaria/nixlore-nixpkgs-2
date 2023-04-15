From: "Rampoina" <rampoina@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] kobodeluxe: add patch from debian to fix the game being paused forever Also replaces the existing patch with the equivalent one from Debian
Date: Sat, 15 Apr 2023 15:22:45 +0000
Message-ID: <226299.patch.ed5e4cb65494@nixpkgs.nixlore.dev>
In-Reply-To: <226299@nixpkgs.nixlore.dev>
References: <226299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226299/commits/ed5e4cb65494cc93d739622a6e821dee693b5056
X-GitHub-Login: Rampoina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/kobodeluxe/default.nix   | 13 ++++-
 pkgs/games/kobodeluxe/glibc29.patch | 83 -----------------------------
 2 files changed, 11 insertions(+), 85 deletions(-)
 delete mode 100644 pkgs/games/kobodeluxe/glibc29.patch

diff --git a/pkgs/games/kobodeluxe/default.nix b/pkgs/games/kobodeluxe/default.nix
index 9dea90824204..39f7360e7742 100644
--- a/pkgs/games/kobodeluxe/default.nix
+++ b/pkgs/games/kobodeluxe/default.nix
@@ -1,4 +1,4 @@
-{lib, stdenv, fetchurl, SDL, SDL_image, libGLU, libGL} :
+{ lib, stdenv, fetchpatch, fetchurl, SDL, SDL_image, libGLU, libGL }:
 
 stdenv.mkDerivation rec {
   pname = "kobodeluxe";
@@ -14,7 +14,16 @@ stdenv.mkDerivation rec {
     sed -e 's/char \*tok/const char \*tok/' -i graphics/window.cpp
   '';
 
-  patches = [ ./glibc29.patch ];
+  patches = [
+    (fetchpatch { # Fixes a build failure: error const enemy kind pipe2 redeclared as different kind of symbol
+      url = "https://sources.debian.org/data/main/k/${pname}/${version}-10/debian/patches/04_enemies-pipe-decl.patch";
+      sha256 = "sha256-myMhB7+7y6EeD+xIfeHTbJPLrulyQmzpTxuNX1azpSY=";
+    })
+    (fetchpatch { # Fixes the game being stuck in the pause state
+      url = "https://sources.debian.org/data/main/k/${pname}/${version}-10/debian/patches/ignore-appinputfocus.patch";
+      sha256 = "sha256-RTLeF2hvQJ4F9+dJvTL25VXD1RFrJsmcDsZSIYOhYYo=";
+    })
+  ];
 
   meta = {
     homepage = "http://olofson.net/kobodl/";
diff --git a/pkgs/games/kobodeluxe/glibc29.patch b/pkgs/games/kobodeluxe/glibc29.patch
deleted file mode 100644
index 7a9ef355a821..000000000000
--- a/pkgs/games/kobodeluxe/glibc29.patch
+++ /dev/null
@@ -1,83 +0,0 @@
---- a/enemies.h
-+++ b/enemies.h
-@@ -70,9 +70,9 @@
- extern const enemy_kind bomb2;
- extern const enemy_kind bombdeto;
- extern const enemy_kind cannon;
--extern const enemy_kind pipe1;
-+extern const enemy_kind pipeone;
- extern const enemy_kind core;
--extern const enemy_kind pipe2;
-+extern const enemy_kind pipetwo;
- extern const enemy_kind rock;
- extern const enemy_kind ring;
- extern const enemy_kind enemy_m1;
-@@ -430,7 +430,7 @@
- 
- inline int _enemy::is_pipe()
- {
--	return ((_state != notuse) && ((ek == &pipe1) || (ek == &pipe2)));
-+	return ((_state != notuse) && ((ek == &pipeone) || (ek == &pipetwo)));
- }
- 
- 
---- a/enemy.cpp
-+++ b/enemy.cpp
-@@ -713,7 +713,7 @@
- 
- void _enemy::kill_cannon()
- {
--	enemies.make(&pipe1, CS2PIXEL(x), CS2PIXEL(y));
-+	enemies.make(&pipeone, CS2PIXEL(x), CS2PIXEL(y));
- 	sound.g_base_node_explo(x, y);
- 	release();
- }
-@@ -755,10 +755,10 @@
- 
- void _enemy::kill_core()
- {
--	enemies.make(&pipe2, CS2PIXEL(x), CS2PIXEL(y), 0, 0, 3);
--	enemies.make(&pipe2, CS2PIXEL(x), CS2PIXEL(y), 0, 0, 7);
--	enemies.make(&pipe2, CS2PIXEL(x), CS2PIXEL(y), 0, 0, 1);
--	enemies.make(&pipe2, CS2PIXEL(x), CS2PIXEL(y), 0, 0, 5);
-+	enemies.make(&pipetwo, CS2PIXEL(x), CS2PIXEL(y), 0, 0, 3);
-+	enemies.make(&pipetwo, CS2PIXEL(x), CS2PIXEL(y), 0, 0, 7);
-+	enemies.make(&pipetwo, CS2PIXEL(x), CS2PIXEL(y), 0, 0, 1);
-+	enemies.make(&pipetwo, CS2PIXEL(x), CS2PIXEL(y), 0, 0, 5);
- 	enemies.make(&explosion4, CS2PIXEL(x), CS2PIXEL(y));
- 	sound.g_base_core_explo(x, y);
- 	release();
-@@ -851,7 +851,7 @@
- 		screen.set_map(x1, y1, m ^ a);
- 	release();
- }
--const enemy_kind pipe1 = {
-+const enemy_kind pipeone = {
- 	0,
- 	&_enemy::make_pipe1,
- 	&_enemy::move_pipe1,
-@@ -978,19 +978,19 @@
- 	}
- 	p ^= a;
- 	if(p & U_MASK)
--		enemies.make(&pipe2, CS2PIXEL(x), CS2PIXEL(y), 0, 0, 1);
-+		enemies.make(&pipetwo, CS2PIXEL(x), CS2PIXEL(y), 0, 0, 1);
- 	if(p & R_MASK)
--		enemies.make(&pipe2, CS2PIXEL(x), CS2PIXEL(y), 0, 0, 3);
-+		enemies.make(&pipetwo, CS2PIXEL(x), CS2PIXEL(y), 0, 0, 3);
- 	if(p & D_MASK)
--		enemies.make(&pipe2, CS2PIXEL(x), CS2PIXEL(y), 0, 0, 5);
-+		enemies.make(&pipetwo, CS2PIXEL(x), CS2PIXEL(y), 0, 0, 5);
- 	if(p & L_MASK)
--		enemies.make(&pipe2, CS2PIXEL(x), CS2PIXEL(y), 0, 0, 7);
-+		enemies.make(&pipetwo, CS2PIXEL(x), CS2PIXEL(y), 0, 0, 7);
- 	manage.add_score(10);
- 	release();
- }
- 
- 
--const enemy_kind pipe2 = {
-+const enemy_kind pipetwo = {
- 	0,
- 	&_enemy::make_pipe2,
- 	&_enemy::move_pipe2,
