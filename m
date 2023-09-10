From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] windowmaker: 0.95.9 -> 0.96.0
Date: Sun, 10 Sep 2023 00:19:16 +0000
Message-ID: <254316.patch.da6dff73e11a@nixpkgs.nixlore.dev>
In-Reply-To: <254316@nixpkgs.nixlore.dev>
References: <254316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254316/commits/da6dff73e11aa4b9b4d42d49ff59cd184448feef
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wi/windowmaker/package.nix | 28 +++++++++++++++----------
 1 file changed, 17 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/wi/windowmaker/package.nix b/pkgs/by-name/wi/windowmaker/package.nix
index 33428495abfc..2381c16f41ae 100644
--- a/pkgs/by-name/wi/windowmaker/package.nix
+++ b/pkgs/by-name/wi/windowmaker/package.nix
@@ -1,33 +1,38 @@
 { lib
 , stdenv
-, fetchurl
+, fetchFromRepoOrCz
+, autoreconfHook
 , pkg-config
+, imagemagick
 , libX11
 , libXext
 , libXft
-, libXmu
 , libXinerama
-, libXrandr
+, libXmu
 , libXpm
-, imagemagick
-, libpng
-, libjpeg
+, libXrandr
+, libXres
 , libexif
+, libjpeg
+, libpng
 , libtiff
 , giflib
 , libwebp
+, pango
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "windowmaker";
-  version = "0.95.9";
+  version = "0.96.0";
 
-  src = fetchurl {
-    url = "http://windowmaker.org/pub/source/release/WindowMaker-${finalAttrs.version}.tar.gz";
-    hash = "sha256-8iNY/2AwFnDh4rUC+q0PLaf/iXZjLVOPlf5GOOnGtxQ=";
+  src = fetchFromRepoOrCz {
+    repo = "wmaker-crm";
+    rev = "wmaker-${finalAttrs.version}";
+    hash = "sha256-6DS5KztCNWPQL6/qJ5vlkOup2ourxSNf6LLTFYpPWi8=";
   };
 
   nativeBuildInputs = [
+    autoreconfHook
     pkg-config
   ];
 
@@ -41,15 +46,16 @@ stdenv.mkDerivation (finalAttrs: {
     libXmu
     libXpm
     libXrandr
+    libXres
     libexif
     libjpeg
     libpng
     libtiff
     libwebp
+    pango
   ];
 
   configureFlags = [
-    "--disable-magick" # Many distros reported imagemagick fails to be found
     "--enable-modelock"
     "--enable-randr"
     "--enable-webp"
