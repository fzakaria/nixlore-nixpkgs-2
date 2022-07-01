From: "Dmitry Bogatov" <git#v1@kaction.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 062/100] Revert "texinfo4: use recent config.guess script"
Date: Fri, 01 Jul 2022 21:12:02 +0000
Message-ID: <179844.patch.fb3951c8aff3@nixpkgs.nixlore.dev>
In-Reply-To: <179844@nixpkgs.nixlore.dev>
References: <179844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179844/commits/fb3951c8aff3014ab9b244279fe61b611107c2f5
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 767d31165ad7442518e761521e2f1f17d8336abd.
---
 pkgs/development/tools/misc/texinfo/4.13a.nix | 14 +-------------
 1 file changed, 1 insertion(+), 13 deletions(-)

diff --git a/pkgs/development/tools/misc/texinfo/4.13a.nix b/pkgs/development/tools/misc/texinfo/4.13a.nix
index 2f753e5113ed..b8da38ace6fb 100644
--- a/pkgs/development/tools/misc/texinfo/4.13a.nix
+++ b/pkgs/development/tools/misc/texinfo/4.13a.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, texinfo, ncurses, xz, autoconf }:
+{ stdenv, fetchurl, texinfo, ncurses, xz }:
 
 stdenv.mkDerivation rec {
   pname = "texinfo";
@@ -9,18 +9,6 @@ stdenv.mkDerivation rec {
     sha256 = "1rf9ckpqwixj65bw469i634897xwlgkm5i9g2hv3avl6mv7b0a3d";
   };
 
-  autoconfSrc = autoconf.src;
-
-  # We need texinfo4 to build documentation of GNU m4, and version of
-  # config.guess bundled in texinfo4 is too old to recognize some CI
-  # platforms (see #172225).
-  #
-  # Using autoreconfHook results in infinity recursion.
-  postPatch = ''
-    tar xf $autoconfSrc
-    cp -v ./autoconf-*/build-aux/config.guess ./build-aux/config.guess
-  '';
-
   buildInputs = [ ncurses ];
   nativeBuildInputs = [ xz ];
 
