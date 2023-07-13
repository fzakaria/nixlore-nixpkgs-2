From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] musescore: Switch to wrapQtAppsHook and stdenv.mkDerivation
Date: Thu, 13 Jul 2023 15:41:46 +0000
Message-ID: <243298.patch.4416f5b78a27@nixpkgs.nixlore.dev>
In-Reply-To: <243298@nixpkgs.nixlore.dev>
References: <243298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243298/commits/4416f5b78a27371de63d06aa0cc73cbbf9f0e8ea
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The usage of libsForQt5's mkDerivation is deprecated.
---
 pkgs/applications/audio/musescore/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/audio/musescore/default.nix b/pkgs/applications/audio/musescore/default.nix
index ebe9430cf62b..01be6ec7615a 100644
--- a/pkgs/applications/audio/musescore/default.nix
+++ b/pkgs/applications/audio/musescore/default.nix
@@ -1,8 +1,9 @@
-{ mkDerivation
+{ stdenv
 , lib
 , fetchFromGitHub
 , fetchpatch
 , cmake
+, wrapQtAppsHook
 , pkg-config
 , ninja
 , alsa-lib
@@ -30,7 +31,7 @@
 , nixosTests
 }:
 
-mkDerivation rec {
+stdenv.mkDerivation rec {
   pname = "musescore";
   version = "4.1.0";
 
@@ -60,6 +61,7 @@ mkDerivation rec {
   ];
 
   nativeBuildInputs = [
+    wrapQtAppsHook
     cmake
     pkg-config
     ninja
