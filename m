From: "laura" <laurailway.git@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] freetube: changed electron version to _22
Date: Tue, 29 Aug 2023 01:22:53 +0000
Message-ID: <252061.patch.5ec3d9c98eee@nixpkgs.nixlore.dev>
In-Reply-To: <252061@nixpkgs.nixlore.dev>
References: <252061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252061/commits/5ec3d9c98eee42d2ac0c839b3a89e10f5614849c
X-GitHub-Login: LAURAilway
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

electron changed to fix https://github.com/FreeTubeApp/FreeTube/issues/3953#issue-1868288184
---
 pkgs/applications/video/freetube/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/video/freetube/default.nix b/pkgs/applications/video/freetube/default.nix
index 389a3d06cd5eb..047b1bca94bd2 100644
--- a/pkgs/applications/video/freetube/default.nix
+++ b/pkgs/applications/video/freetube/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, lib, fetchurl, appimageTools, makeWrapper, electron }:
+{ stdenv, lib, fetchurl, appimageTools, makeWrapper, electron_22 }:
 
 stdenv.mkDerivation rec {
   pname = "freetube";
@@ -36,7 +36,7 @@ stdenv.mkDerivation rec {
   '';
 
   postFixup = ''
-    makeWrapper ${electron}/bin/electron $out/bin/${pname} \
+    makeWrapper ${electron_22}/bin/electron $out/bin/${pname} \
       --add-flags $out/share/${pname}/resources/app.asar
   '';
 
