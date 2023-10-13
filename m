From: "LAURAilway" <laurailway.git@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] freetube: change electron to electron_22 (#252061)
Date: Fri, 13 Oct 2023 14:43:44 +0000
Message-ID: <260900.patch.3b6085286e84@nixpkgs.nixlore.dev>
In-Reply-To: <260900@nixpkgs.nixlore.dev>
References: <260900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260900/commits/3b6085286e84808bf25467bd84a8c031f2c99412
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* freetube: changed electron version to _22

electron changed to fix https://github.com/FreeTubeApp/FreeTube/issues/3953#issue-1868288184

(cherry picked from commit b3dacf0b74edaeec8a54af0d5dcc8bad9dc73e1c)
---
 pkgs/applications/video/freetube/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/video/freetube/default.nix b/pkgs/applications/video/freetube/default.nix
index 389a3d06cd5e..82bcb8c85668 100644
--- a/pkgs/applications/video/freetube/default.nix
+++ b/pkgs/applications/video/freetube/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, lib, fetchurl, appimageTools, makeWrapper, electron }:
+{ stdenv, lib, fetchurl, appimageTools, makeWrapper, electron_22 }:
 
 stdenv.mkDerivation rec {
   pname = "freetube";
@@ -35,8 +35,9 @@ stdenv.mkDerivation rec {
     runHook postInstall
   '';
 
+  # Electron version is set to 22 in order to match upstream
   postFixup = ''
-    makeWrapper ${electron}/bin/electron $out/bin/${pname} \
+    makeWrapper ${electron_22}/bin/electron $out/bin/${pname} \
       --add-flags $out/share/${pname}/resources/app.asar
   '';
 
