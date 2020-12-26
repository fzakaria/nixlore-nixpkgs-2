From: "Andreas" <hamburger1984@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 40/40] Revert "amdvlk: add dependencies git and libffi"
Date: Sat, 26 Dec 2020 21:04:56 +0000
Message-ID: <107666.patch.85be95c8f232@nixpkgs.nixlore.dev>
In-Reply-To: <107666@nixpkgs.nixlore.dev>
References: <107666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107666/commits/85be95c8f23268b2d34ee8105c2b5bb6dc076f96
X-GitHub-Login: hamburger1984
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 4e7911c8457e868bf8752630a6ccf54599b3bf5b.
---
 pkgs/development/libraries/amdvlk/default.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/development/libraries/amdvlk/default.nix b/pkgs/development/libraries/amdvlk/default.nix
index fa76662923c6..f6859c943642 100644
--- a/pkgs/development/libraries/amdvlk/default.nix
+++ b/pkgs/development/libraries/amdvlk/default.nix
@@ -12,10 +12,8 @@
 , ncurses
 , openssl
 , wayland
-, libffi
 , xorg
 , zlib
-, git
 }:
 let
 
@@ -37,7 +35,6 @@ in stdenv.mkDerivation rec {
     ncurses
     openssl
     wayland
-    libffi
     xorg.libX11
     xorg.libxcb
     xorg.xcbproto
@@ -50,7 +47,6 @@ in stdenv.mkDerivation rec {
 
   nativeBuildInputs = [
     cmake
-    git
     ninja
     patchelf
     perl
