From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] Add darwin build
Date: Wed, 29 Jul 2020 12:47:12 +0000
Message-ID: <94170.patch.3124c9bf9078@nixpkgs.nixlore.dev>
In-Reply-To: <94170@nixpkgs.nixlore.dev>
References: <94170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94170/commits/3124c9bf9078dc0af12e428eac9d038321f03c7f
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/the-powder-toy/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/games/the-powder-toy/default.nix b/pkgs/games/the-powder-toy/default.nix
index ed0c4839611e..8600d2556996 100644
--- a/pkgs/games/the-powder-toy/default.nix
+++ b/pkgs/games/the-powder-toy/default.nix
@@ -1,6 +1,7 @@
 { stdenv, fetchFromGitHub, scons, pkgconfig, SDL2, lua, fftwFloat,
-  zlib, bzip2, curl }:
+  zlib, bzip2, curl, darwin }:
 
+with stdenv.lib;
 stdenv.mkDerivation rec {
   pname = "the-powder-toy";
   version = "95.0";
@@ -13,7 +14,10 @@ stdenv.mkDerivation rec {
   };
 
   nativeBuildInputs = [ scons pkgconfig ];
-
+  
+  propagatedBuildInputs = stdenv.lib.optionals stdenv.isDarwin 
+    [ (darwin.apple_sdk.frameworks.Cocoa) ];
+  
   buildInputs = [ SDL2 lua fftwFloat zlib bzip2 curl ];
 
   installPhase = ''
