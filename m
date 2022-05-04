From: =?utf-8?q?Dominik_Xaver_H=C3=B6rl?= <hoe.dom@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] xteddy: use mkDerivation new style recursion (#119942)
Date: Wed, 04 May 2022 14:49:26 +0000
Message-ID: <171540.patch.45113df27729@nixpkgs.nixlore.dev>
In-Reply-To: <171540@nixpkgs.nixlore.dev>
References: <171540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171540/commits/45113df2772945687bcea293f10cc79841927fcc
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/xteddy/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/misc/xteddy/default.nix b/pkgs/applications/misc/xteddy/default.nix
index 481255393472..c852bce1458d 100644
--- a/pkgs/applications/misc/xteddy/default.nix
+++ b/pkgs/applications/misc/xteddy/default.nix
@@ -1,20 +1,20 @@
 { lib, stdenv, fetchFromGitLab, pkg-config, xorg, imlib2, makeWrapper }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (final: {
   pname = "xteddy";
   version = "2.2-5";
   src = fetchFromGitLab {
     domain = "salsa.debian.org";
     owner = "games-team";
-    repo = pname;
-    rev = "debian/${version}";
+    repo = "xteddy";
+    rev = "debian/${final.version}";
     sha256 = "0rm7w78d6qajq4fvi4agyqm0c70f3c1i0cy2jdb6kqql2k8w78qy";
   };
 
   nativeBuildInputs = [ pkg-config makeWrapper ];
   buildInputs = [ imlib2 xorg.libX11 xorg.libXext ];
 
-  patches = [ "${src}/debian/patches/10_libXext.patch" "${src}/debian/patches/wrong-man-page-section.patch" ];
+  patches = [ "${final.src}/debian/patches/10_libXext.patch" "${final.src}/debian/patches/wrong-man-page-section.patch" ];
 
   postPatch = ''
     sed -i "s:/usr/games/xteddy:$out/bin/xteddy:" xtoys
@@ -40,4 +40,4 @@ stdenv.mkDerivation rec {
     maintainers = [ maintainers.xaverdh ];
     platforms = platforms.linux;
   };
-}
+})
