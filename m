From: "Lewis Arias" <lewisgarias@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] sm64ex{-coop}: change bin/sm64ex to be a binary to be a symlink to the real one share/sm64ex and small cleanup
Date: Fri, 04 Aug 2023 21:33:18 +0000
Message-ID: <247227.patch.51d66ce61c75@nixpkgs.nixlore.dev>
In-Reply-To: <247227@nixpkgs.nixlore.dev>
References: <247227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247227/commits/51d66ce61c75c48e4699322c7211aa51d28d0f42
X-GitHub-Login: ArtixBTW
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is because newer versions of sm64ex-coop need a lang folder next to the binary, but putting that in `bin` would be clunky
---
 pkgs/games/sm64ex/generic.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/games/sm64ex/generic.nix b/pkgs/games/sm64ex/generic.nix
index 95ba3be4a569..9c36b2459c7d 100644
--- a/pkgs/games/sm64ex/generic.nix
+++ b/pkgs/games/sm64ex/generic.nix
@@ -10,7 +10,6 @@
 
 , lib
 , stdenv
-, fetchFromGitHub
 , python3
 , pkg-config
 , audiofile
@@ -33,7 +32,7 @@
   }
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   inherit pname version src postInstall;
 
   nativeBuildInputs = [
@@ -64,7 +63,9 @@ stdenv.mkDerivation rec {
     runHook preInstall
 
     mkdir -p $out/bin
-    cp build/${region}_pc/sm64.${region}.f3dex2e $out/bin/sm64ex
+    mkdir -p $out/share/sm64ex
+    cp build/${region}_pc/sm64.${region}.f3dex2e $out/share/sm64ex/sm64ex
+    ln -s $out/share/sm64ex/sm64ex $out/bin/sm64ex
 
     runHook postInstall
   '';
