From: "polygon" <polygon@wh2.tu-dresden.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] liquidwar: fix build
Date: Thu, 03 Jun 2021 10:48:04 +0000
Message-ID: <125480.patch.9afb66ad4ba1@nixpkgs.nixlore.dev>
In-Reply-To: <125480@nixpkgs.nixlore.dev>
References: <125480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125480/commits/9afb66ad4ba12a79d0cce8808a79d491e7a001d8
X-GitHub-Login: polygon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Configure script would try to use guile-config to determine guile
configuration which in turn would attempt to use pkg-config.
Since pkg-config was not available in the build, guile-config would
fail and some default options would be used causing guile config to
not be properly picked up. Fixed by adding pkg-config to dependencies.
---
 pkgs/games/liquidwar/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/games/liquidwar/default.nix b/pkgs/games/liquidwar/default.nix
index 09ddcb0346c8..66ad919c51ed 100644
--- a/pkgs/games/liquidwar/default.nix
+++ b/pkgs/games/liquidwar/default.nix
@@ -3,7 +3,8 @@
 , expat, gettext, perl, guile
 , SDL, SDL_image, SDL_mixer, SDL_ttf
 , curl, sqlite, libtool, readline
-, libogg, libvorbis, libcaca, csound, cunit } :
+, libogg, libvorbis, libcaca, csound, cunit
+, pkg-config } :
 
 stdenv.mkDerivation rec {
   pname = "liquidwar6";
@@ -25,6 +26,8 @@ stdenv.mkDerivation rec {
     libtool readline
   ];
 
+  nativeBuildInputs = [ pkg-config ];
+
   hardeningDisable = [ "format" ];
 
   NIX_CFLAGS_COMPILE =
