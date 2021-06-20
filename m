From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Apply suggestions from code review
Date: Sun, 20 Jun 2021 04:22:04 +0000
Message-ID: <127524.patch.fac2f63654ec@nixpkgs.nixlore.dev>
In-Reply-To: <127524@nixpkgs.nixlore.dev>
References: <127524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127524/commits/fac2f63654ec7827e2e03a9c6b839683fa57ef95
X-GitHub-Login: beezow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/robotics/emuflight-configurator/default.nix      | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/applications/science/robotics/emuflight-configurator/default.nix b/pkgs/applications/science/robotics/emuflight-configurator/default.nix
index 2bad9fc0d321..2b89a00eb4bd 100644
--- a/pkgs/applications/science/robotics/emuflight-configurator/default.nix
+++ b/pkgs/applications/science/robotics/emuflight-configurator/default.nix
@@ -1,8 +1,6 @@
 {lib, stdenv, fetchurl, unzip, makeDesktopItem, copyDesktopItems, nwjs
 , wrapGAppsHook, gsettings-desktop-schemas, gtk3 }:
 
-let
-in
 stdenv.mkDerivation rec {
   pname = "emuflight-configurator";
   version = "0.3.5";
@@ -17,8 +15,7 @@ stdenv.mkDerivation rec {
   buildInputs = [ gsettings-desktop-schemas gtk3 ];
 
   installPhase = ''
-    mkdir -p $out/bin \
-             $out/share/${pname}
+    mkdir -p $out/bin $out/share/${pname}
 
     cp -r . $out/share/${pname}/
     install -m 444 -D icon/emu_icon_128.png $out/share/icons/hicolor/128x128/apps/${pname}.png
