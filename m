From: "Jason Yundt" <jason@jasonyundt.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] beret: remove leftover file
Date: Sat, 11 Feb 2023 12:37:01 +0000
Message-ID: <215821.patch.73d3af8712dd@nixpkgs.nixlore.dev>
In-Reply-To: <215821@nixpkgs.nixlore.dev>
References: <215821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215821/commits/73d3af8712dd3c7f1e2fd906f13ee3030fa12271
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PR #146312 removed the beret package, but didn’t remove a patch file
that was only used by beret. This commit gets rid of that unused file.
---
 pkgs/games/beret/use-home-dir.patch | 48 -----------------------------
 1 file changed, 48 deletions(-)
 delete mode 100644 pkgs/games/beret/use-home-dir.patch

diff --git a/pkgs/games/beret/use-home-dir.patch b/pkgs/games/beret/use-home-dir.patch
deleted file mode 100644
index c8597a0303b8..000000000000
--- a/pkgs/games/beret/use-home-dir.patch
+++ /dev/null
@@ -1,48 +0,0 @@
-diff -Naur beret-beret-orig/game.c beret-beret/game.c
---- beret-beret-orig/game.c	2011-12-17 18:51:32.000000000 -0500
-+++ beret-beret/game.c	2011-12-21 13:16:37.047511020 -0500
-@@ -10,12 +10,10 @@
- #include <stdlib.h>
- #include <stdio.h>
- #include <string.h>
--#ifdef __APPLE__
- #include <sys/stat.h>
- #include <unistd.h>
- #include <errno.h>
- #include <pwd.h>
--#endif
- 
- #define CAMSCROLL 15
- #define SCR_WIDTH 780
-@@ -88,12 +86,8 @@
- #define DIRSEP "/"
- #endif
- 
--#ifdef __APPLE__
--#define SUPPORT_PATH "Library/Application Support/Beret/"
--#define RESOURCE_PATH "Beret.app/Contents/Resources/"
--#else
-+#define SUPPORT_PATH ".beret"
- #define RESOURCE_PATH ""
--#endif
- 
- #define QUITMOD_WIN KMOD_ALT
- #define QUITKEY_WIN SDLK_F4
-@@ -812,7 +806,6 @@
- 
- int init() {
- 
--  #ifdef __APPLE__
-   char filestr[512];
-   // Get the home directory of the user.
-   struct passwd *pwd = getpwuid(getuid());
-@@ -827,9 +820,6 @@
-     sprintf(filestr, "%s/saves", support_path);
-     mkdir(filestr, S_IRWXU);
-   }
--  #else
--  sprintf(support_path, "");
--  #endif
- 
-   if (SDL_Init(SDL_INIT_EVERYTHING) == -1) {
-     printf("Error: couldn't initialize SDL\n");
