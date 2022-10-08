From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] astromenace: use xorg.* packages directly instead of xlibsWrapper indirection
Date: Sat, 08 Oct 2022 07:00:54 +0000
Message-ID: <195043.patch.d55a67404f4a@nixpkgs.nixlore.dev>
In-Reply-To: <195043@nixpkgs.nixlore.dev>
References: <195043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195043/commits/d55a67404f4a5b42f6cc75e28ae0eaa3e8bb6a30
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While at it added optional libXinerama depend.
---
 pkgs/games/astromenace/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/games/astromenace/default.nix b/pkgs/games/astromenace/default.nix
index 556b276e210e..f50739d114a0 100644
--- a/pkgs/games/astromenace/default.nix
+++ b/pkgs/games/astromenace/default.nix
@@ -1,4 +1,4 @@
-{ fetchurl, lib, stdenv, cmake, xlibsWrapper, libGLU, libGL, SDL, openal, freealut, libogg, libvorbis, runtimeShell }:
+{ fetchurl, lib, stdenv, cmake, xorg, libGLU, libGL, SDL, openal, fontconfig, freealut, freetype, libogg, libvorbis, runtimeShell }:
 
 stdenv.mkDerivation rec {
   pname = "astromenace";
@@ -10,7 +10,7 @@ stdenv.mkDerivation rec {
   };
 
   nativeBuildInputs = [ cmake ];
-  buildInputs = [ xlibsWrapper libGLU libGL SDL openal freealut libogg libvorbis ];
+  buildInputs = [ xorg.libICE xorg.libX11 xorg.libXinerama libGLU libGL SDL openal fontconfig freealut freetype libogg libvorbis ];
 
   postBuild = ''
     ./AstroMenace --pack --rawdata=../RAW_VFS_DATA
