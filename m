From: "Karol Chmist" <info+github@chmist.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Fix devilutionx dependency on static SDL2
Date: Mon, 08 Jun 2020 20:55:21 +0000
Message-ID: <89843.patch.f71d7e84a43e@nixpkgs.nixlore.dev>
In-Reply-To: <89843@nixpkgs.nixlore.dev>
References: <89843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89843/commits/f71d7e84a43ebb53f843a354674878bd2b760a54
X-GitHub-Login: karolchmist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/devilutionx/default.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/games/devilutionx/default.nix b/pkgs/games/devilutionx/default.nix
index 69d7e3ca6662..d0c4d752ec08 100644
--- a/pkgs/games/devilutionx/default.nix
+++ b/pkgs/games/devilutionx/default.nix
@@ -1,5 +1,10 @@
 { stdenv, fetchFromGitHub, cmake, SDL2, SDL2_mixer, SDL2_ttf, libsodium, pkg-config }:
-stdenv.mkDerivation rec {
+
+let
+  # Cmake needs static SDL2
+  SDL2' = SDL2.override { withStatic = true; };
+
+in stdenv.mkDerivation rec {
   version = "1.0.1";
   pname = "devilutionx";
 
@@ -16,7 +21,7 @@ stdenv.mkDerivation rec {
   ];
 
   nativeBuildInputs = [ pkg-config cmake ];
-  buildInputs = [ libsodium SDL2 SDL2_mixer SDL2_ttf ];
+  buildInputs = [ libsodium SDL2' SDL2_mixer SDL2_ttf ];
 
   installPhase = ''
     runHook preInstall
