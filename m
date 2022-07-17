From: "aszlig" <aszlig@nix.build>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] uqm: Switch to building with SDL2
Date: Sun, 17 Jul 2022 07:27:56 +0000
Message-ID: <181810.patch.91e092ab688c@nixpkgs.nixlore.dev>
In-Reply-To: <181810@nixpkgs.nixlore.dev>
References: <181810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181810/commits/91e092ab688c340fffba3b77ac1ffa5a2fa67fc4
X-GitHub-Login: athas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Version 0.8.0 finally has support for SDL2 and thus much better support
for multiple monitors. While I'm currently on my crap^Wlaptop, I can't
test support for it, however when trying UQM with SDL1 it wasn't even
able to create a window:

  Couldn't set OpenGL 800x600x32 video mode: Couldn't find matching GLX visual
  Couldn't set OpenGL 800x600x24 video mode: Couldn't find matching GLX visual
  Couldn't set OpenGL 800x600x16 video mode: Couldn't find matching GLX visual
  Couldn't set any OpenGL 800x600 video mode!
  Could not initialize video: no fallback at start of program!
  Do not know how to display an error box

SDL2 on the other hand works like a charm and it also scales properly
when you resize the window (one thing that has annoyed me with the SDL1
version in the past).

Signed-off-by: aszlig <aszlig@nix.build>
---
 pkgs/games/uqm/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/games/uqm/default.nix b/pkgs/games/uqm/default.nix
index 9069991a87fa..797c41916f1c 100644
--- a/pkgs/games/uqm/default.nix
+++ b/pkgs/games/uqm/default.nix
@@ -1,5 +1,5 @@
 { stdenv, lib, fetchurl, fetchFromGitHub, pkg-config, libGLU, libGL
-, SDL, SDL_image, libpng, libvorbis, libogg, libmikmod
+, SDL2, libpng, libvorbis, libogg, libmikmod
 
 , use3DOVideos ? false, requireFile ? null, writeText ? null
 , haskellPackages ? null
@@ -51,7 +51,7 @@ in stdenv.mkDerivation rec {
   };
 
   nativeBuildInputs = [ pkg-config ];
-  buildInputs = [ SDL SDL_image libpng libvorbis libogg libmikmod libGLU libGL ];
+  buildInputs = [ SDL2 libpng libvorbis libogg libmikmod libGLU libGL ];
 
   postUnpack = ''
     mkdir -p uqm-${version}/content/packages
