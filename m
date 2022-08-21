From: "Thibault Lemaire" <thibault.lemaire@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gzdoom: Fix kdialog not found
Date: Sun, 21 Aug 2022 10:19:19 +0000
Message-ID: <187713.patch.ed3b06d8b5ef@nixpkgs.nixlore.dev>
In-Reply-To: <187713@nixpkgs.nixlore.dev>
References: <187713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187713/commits/ed3b06d8b5ef6b10a631fffefe7843e9fa88eabe
X-GitHub-Login: ThibaultLemaire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Azat Bahawi <azat@bahawi.net>
---
 pkgs/games/gzdoom/default.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/games/gzdoom/default.nix b/pkgs/games/gzdoom/default.nix
index 57825e781cae..c2489e5d033e 100644
--- a/pkgs/games/gzdoom/default.nix
+++ b/pkgs/games/gzdoom/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchFromGitHub, cmake, makeWrapper, openal, fluidsynth
+{ lib, stdenv, fetchFromGitHub, fetchpatch, cmake, makeWrapper, openal, fluidsynth
 , soundfont-fluid, libGL, SDL2, bzip2, zlib, libjpeg, libsndfile, libvpx, mpg123
 , game-music-emu, pkg-config, copyDesktopItems, makeDesktopItem }:
 
@@ -52,6 +52,13 @@ let
       zmusic
     ];
 
+    patches = [
+      (fetchpatch {  # TODO: Delete me when upgrading to 4.9
+        url = "https://github.com/ZDoom/gzdoom/commit/aae85a1b9169953d8dcc5f138a477d5c7d75addb.patch";
+        sha256 = "upuLDgVMaGaFSVaDV9Hj13DR5LUma51xv+Mfsz9m9a0=";
+      })
+    ];
+
     NIX_CFLAGS_LINK = "-lopenal -lfluidsynth";
 
     desktopItems = [
