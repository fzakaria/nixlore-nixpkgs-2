From: "Lucas Franceschino" <lucas.franceschino@inria.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] plotutils: fix
Date: Sat, 14 May 2022 16:00:09 +0000
Message-ID: <173046.patch.91aeebc073a9@nixpkgs.nixlore.dev>
In-Reply-To: <173046@nixpkgs.nixlore.dev>
References: <173046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173046/commits/91aeebc073a9392b2d30647f26907cd31fa6c798
X-GitHub-Login: W95Psp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/graphics/plotutils/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/graphics/plotutils/default.nix b/pkgs/tools/graphics/plotutils/default.nix
index 57cfe988b0b7..b803d142555b 100644
--- a/pkgs/tools/graphics/plotutils/default.nix
+++ b/pkgs/tools/graphics/plotutils/default.nix
@@ -1,4 +1,4 @@
-{ fetchurl, lib, stdenv, libpng, autoreconfHook }:
+{ fetchurl, lib, stdenv, libpng, libjpeg, autoreconfHook }:
 
 # debian splits this package into plotutils and libplot2c2
 
@@ -15,7 +15,7 @@ stdenv.mkDerivation rec {
   };
 
   nativeBuildInputs = [ autoreconfHook ];
-  buildInputs = [ libpng ];
+  buildInputs = [ libpng libjpeg.dev ];
   patches = map fetchurl (import ./debian-patches.nix);
 
   preBuild = ''
