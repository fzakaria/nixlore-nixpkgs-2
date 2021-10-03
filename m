From: "Ivan" <ivan.d.balashov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] fixed issues pointed out in pull request comments/review
Date: Sun, 03 Oct 2021 15:20:52 +0000
Message-ID: <140386.patch.1808f765bbf2@nixpkgs.nixlore.dev>
In-Reply-To: <140386@nixpkgs.nixlore.dev>
References: <140386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140386/commits/1808f765bbf23310fe783643bf7945174886bc4c
X-GitHub-Login: almostnobody
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../video/kodi-packages/elementum/default.nix | 22 ++++++-------------
 1 file changed, 7 insertions(+), 15 deletions(-)

diff --git a/pkgs/applications/video/kodi-packages/elementum/default.nix b/pkgs/applications/video/kodi-packages/elementum/default.nix
index 3f8c313de90d..ca460d68b5c2 100644
--- a/pkgs/applications/video/kodi-packages/elementum/default.nix
+++ b/pkgs/applications/video/kodi-packages/elementum/default.nix
@@ -1,7 +1,6 @@
-{ stdenv, lib, pkgs, autoPatchelfHook, buildKodiAddon, ... }:
+{ stdenv, lib, autoPatchelfHook, buildKodiAddon, addonDir, kodi, fetchurl, unzip }:
 let
-  addonDir = "/share/kodi/addons";
-  python = pkgs.kodi.pythonPackages.python.withPackages (p: with p; [ flake8 ]);
+  python = kodi.pythonPackages.python.withPackages (p: with p; [ flake8 ]);
   os = "${stdenv.hostPlatform.system}";
   osname = {
     x86_64-linux = "linux_x64";
@@ -24,7 +23,7 @@ buildKodiAddon rec {
   namespace = "plugin.video.elementum";
   version = "0.1.83";
 
-  src = pkgs.fetchurl {
+  src = fetchurl {
     url = "https://github.com/elgatito/plugin.video.elementum/releases/download/v${version}/plugin.video.elementum-${version}.${osname}.zip";
     sha256 = hash;
   };
@@ -32,30 +31,23 @@ buildKodiAddon rec {
   nativeBuildInputs = [
     autoPatchelfHook
     python
-    pkgs.unzip
+    unzip
   ];
-  buildInputs = with pkgs; [
+  buildInputs = [
     stdenv.cc.cc.lib
   ];
 
-  patchPhase = ''
-    rm Makefile
-  '';
-
-  buildPHase = ":";
+  dontBuild = true;
 
   installPhase = ''
     mkdir -p $out${addonDir}/${namespace}/
     cp -r ./ $out${addonDir}/${namespace}/
   '';
 
-  propagatedBuildInputs = [
-  ];
-
   meta = with lib; {
     homepage = "https://elementumorg.github.io/";
     description = "Elementum addon is an addon for Kodi, that manages your virtual library, syncs with your Trakt account .";
     license = licenses.gpl2;
-    maintainers = teams.kodi.members;
+    maintainers = almostnobody;
   };
 }
