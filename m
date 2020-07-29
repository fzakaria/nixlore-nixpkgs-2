From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] Minor refactor
Date: Wed, 29 Jul 2020 12:47:13 +0000
Message-ID: <94170.patch.1259f7715706@nixpkgs.nixlore.dev>
In-Reply-To: <94170@nixpkgs.nixlore.dev>
References: <94170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94170/commits/1259f771570604288066b90203e09dd1b5eca721
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/the-powder-toy/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/games/the-powder-toy/default.nix b/pkgs/games/the-powder-toy/default.nix
index 8600d2556996..7ab84b0ea8ea 100644
--- a/pkgs/games/the-powder-toy/default.nix
+++ b/pkgs/games/the-powder-toy/default.nix
@@ -1,7 +1,6 @@
 { stdenv, fetchFromGitHub, scons, pkgconfig, SDL2, lua, fftwFloat,
   zlib, bzip2, curl, darwin }:
 
-with stdenv.lib;
 stdenv.mkDerivation rec {
   pname = "the-powder-toy";
   version = "95.0";
@@ -16,7 +15,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ scons pkgconfig ];
   
   propagatedBuildInputs = stdenv.lib.optionals stdenv.isDarwin 
-    [ (darwin.apple_sdk.frameworks.Cocoa) ];
+    [ darwin.apple_sdk.frameworks.Cocoa ];
   
   buildInputs = [ SDL2 lua fftwFloat zlib bzip2 curl ];
 
