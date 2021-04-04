From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] devilutionx: remove not required enableParallelBuilding, move unstable to version number
Date: Sun, 04 Apr 2021 22:45:27 +0000
Message-ID: <118513.patch.1f79e3530b79@nixpkgs.nixlore.dev>
In-Reply-To: <118513@nixpkgs.nixlore.dev>
References: <118513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118513/commits/1f79e3530b79eb1ce2803c55322c9267938dab01
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/devilutionx/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/games/devilutionx/default.nix b/pkgs/games/devilutionx/default.nix
index 1e88907cc17d..af036696c048 100644
--- a/pkgs/games/devilutionx/default.nix
+++ b/pkgs/games/devilutionx/default.nix
@@ -1,7 +1,7 @@
 { lib, stdenv, fetchFromGitHub, cmake, SDL2, SDL2_mixer, SDL2_ttf, libsodium, pkg-config }:
 stdenv.mkDerivation rec {
-  version = "2020-10-20";
-  pname = "devilutionx-unstable";
+  pname = "devilutionx";
+  version = "unstable-2020-10-20";
 
   src = fetchFromGitHub {
     owner = "diasurgical";
@@ -19,8 +19,6 @@ stdenv.mkDerivation rec {
     "-DBINARY_RELEASE=ON"
   ];
 
-  enableParallelBuilding = true;
-
   nativeBuildInputs = [ pkg-config cmake ];
   buildInputs = [ libsodium SDL2 SDL2_mixer SDL2_ttf ];
 
