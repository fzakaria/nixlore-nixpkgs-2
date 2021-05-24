From: "sophrosyne97" <joshuaortiz@tutanota.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pinball: fix build error
Date: Mon, 24 May 2021 21:43:44 +0000
Message-ID: <124304.patch.02dd95d8dfcb@nixpkgs.nixlore.dev>
In-Reply-To: <124304@nixpkgs.nixlore.dev>
References: <124304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124304/commits/02dd95d8dfcb45ae6892689e431ed6d4d4380c8a
X-GitHub-Login: sophrosyne97
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/pinball/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/games/pinball/default.nix b/pkgs/games/pinball/default.nix
index b7abf1dac8cb..a6b4b6c435c8 100644
--- a/pkgs/games/pinball/default.nix
+++ b/pkgs/games/pinball/default.nix
@@ -1,5 +1,5 @@
 { lib, stdenv, fetchurl, autoreconfHook, pkg-config
-, libglvnd, SDL, SDL_image, SDL_mixer, xorg
+, libglvnd, SDL, SDL_image, SDL_mixer, xorg, automake
 }:
 
 stdenv.mkDerivation rec {
@@ -15,7 +15,7 @@ stdenv.mkDerivation rec {
     sed -i 's/^AUTOMAKE_OPTIONS = gnu$/AUTOMAKE_OPTIONS = foreign/' Makefile.am
   '';
 
-  nativeBuildInputs = [ autoreconfHook pkg-config ];
+  nativeBuildInputs = [ automake autoreconfHook pkg-config ];
   buildInputs = [ libglvnd SDL SDL_image SDL_mixer xorg.libSM ];
   strictDeps = true;
 
