From: "ajs124" <git@ajs124.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/62] beret: remove after being marked broken for over one year
Date: Fri, 11 Dec 2020 03:28:49 +0000
Message-ID: <106625.patch.e6ded2151816@nixpkgs.nixlore.dev>
In-Reply-To: <106625@nixpkgs.nixlore.dev>
References: <106625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106625/commits/e6ded21518169b83b88322ab73cb3a8b7cdd3257
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was marked in commit 3ddd19959c4d0dbf6a233fa8a47492fdc7ca8411 by Vladimír Čunát on 2015-12-21 (commited on 2015-12-21)
---
 pkgs/games/beret/default.nix        | 41 ------------------------
 pkgs/games/beret/use-home-dir.patch | 48 -----------------------------
 pkgs/top-level/all-packages.nix     |  2 --
 3 files changed, 91 deletions(-)
 delete mode 100644 pkgs/games/beret/default.nix
 delete mode 100644 pkgs/games/beret/use-home-dir.patch

diff --git a/pkgs/games/beret/default.nix b/pkgs/games/beret/default.nix
deleted file mode 100644
index f640e2c6aefa..000000000000
--- a/pkgs/games/beret/default.nix
+++ /dev/null
@@ -1,41 +0,0 @@
-{ stdenv, fetchurl, SDL, SDL_image, SDL_ttf, SDL_mixer }:
-
-stdenv.mkDerivation {
-  name = "beret-1.2.0";
-
-  buildInputs = [ SDL SDL_image SDL_ttf SDL_mixer ];
-
-  NIX_CFLAGS_COMPILE = "-I${SDL.dev}/include/SDL";
-  NIX_CFLAGS_LINK = stdenv.lib.optionalString (!stdenv.isDarwin) "-lgcc_s";
-  NIX_LDFLAGS = stdenv.lib.optionalString stdenv.isDarwin
-    "-framework CoreFoundation -framework OpenGL -framework Cocoa";
-
-  patches = [ ./use-home-dir.patch ];
-
-  postPatch = ''
-    sed -i 's@RESOURCE_PATH ""@RESOURCE_PATH "'$out'/share/"@' game.c
-  '';
-
-  src = fetchurl {
-    url = "https://gitorious.org/beret/beret/archive-tarball/ae029777";
-    name = "beret-1.2.0.tar.gz";
-    sha256 = "1rx9z72id1810fgv8mizk8qxwd1kh5xi07fdhmjc62mh3fn38szc";
-  };
-
-  installPhase = ''
-    mkdir -p $out/bin
-    install -v -m755 beret $out/bin
-    mkdir -p $out/share
-    cp -av tahoma.ttf images music rooms sfx $out/share
-  '';
-
-  meta = with stdenv.lib; {
-    description = "A 2D puzzle-platformer game about a scientist with telekinetic abilities";
-    homepage    = "http://kiwisauce.com/beret/";
-    license     = licenses.lgpl2;
-    maintainers = with maintainers; [ lovek323 ];
-    platforms   = platforms.all;
-    broken = true; # source won't download, and no replacement is visible
-  };
-}
-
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
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 811450b4496e..849e55bf52da 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -25424,8 +25424,6 @@ in
 
   bench = haskell.lib.justStaticExecutables haskellPackages.bench;
 
-  beret = callPackage ../games/beret { };
-
   bitsnbots = callPackage ../games/bitsnbots {
     lua = lua5;
   };
