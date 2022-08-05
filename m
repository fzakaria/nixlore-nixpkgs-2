From: "Emil \"AngryAnt\" Johansen" <git@eej.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] review fixes
Date: Fri, 05 Aug 2022 14:40:34 +0000
Message-ID: <185263.patch.79736fde014e@nixpkgs.nixlore.dev>
In-Reply-To: <185263@nixpkgs.nixlore.dev>
References: <185263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185263/commits/79736fde014ea9e37415c5969e584b3a08940e99
X-GitHub-Login: AngryAnt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/rusty-psn/default.nix | 30 ++++++++++----------
 pkgs/top-level/all-packages.nix              |  2 +-
 2 files changed, 16 insertions(+), 16 deletions(-)

diff --git a/pkgs/applications/misc/rusty-psn/default.nix b/pkgs/applications/misc/rusty-psn/default.nix
index a3e93b871a51..bc0fd96730b5 100644
--- a/pkgs/applications/misc/rusty-psn/default.nix
+++ b/pkgs/applications/misc/rusty-psn/default.nix
@@ -1,4 +1,4 @@
-{ lib 
+{ lib
 , stdenv
 , rustPlatform
 , fetchFromGitHub
@@ -8,13 +8,13 @@
 , openssl
 , xorg
 , libGL
-, gui ? false # build GUI version
+, withGui ? false # build GUI version
 }:
 
 rustPlatform.buildRustPackage rec {
   pname = "rusty-psn";
   version = "0.1.2";
-  
+
   src = fetchFromGitHub {
     owner = "RainbowCookie32";
     repo = "rusty-psn";
@@ -29,7 +29,7 @@ rustPlatform.buildRustPackage rec {
     copyDesktopItems
   ];
 
-  dependencies = if gui then [
+  buildInputs = if withGui then [
     openssl
     xorg.libxcb
     xorg.libX11
@@ -40,19 +40,19 @@ rustPlatform.buildRustPackage rec {
     libGL
     libGL.dev
   ] else [
-  	openssl
+    openssl
   ];
-  buildInputs = dependencies;
 
   buildNoDefaultFeatures = true;
-  buildFeatures = [ (if gui then "egui" else "cli") ];
+  buildFeatures = [ (if withGui then "egui" else "cli") ];
 
   postFixup = ''
-    patchelf --set-rpath "${lib.makeLibraryPath dependencies}" $out/bin/rusty-psn
-    ${if gui then "mv $out/bin/rusty-psn $out/bin/rusty-psn-gui" else ""}
+    patchelf --set-rpath "${lib.makeLibraryPath buildInputs}" $out/bin/rusty-psn
+  '' + lib.optionalString withGui ''
+    mv $out/bin/rusty-psn $out/bin/rusty-psn-gui
   '';
 
-  desktopItem = if gui then makeDesktopItem {
+  desktopItem = lib.optionalString withGui (makeDesktopItem {
     name = "rusty-psn";
     desktopName = "rusty-psn";
     exec = "rusty-psn-gui";
@@ -67,14 +67,14 @@ rustPlatform.buildRustPackage rec {
       "playstation"
       "update"
     ];
-  } else "";
-  desktopItems = if gui then [ desktopItem ] else [];
+  });
+  desktopItems = lib.optionals withGui [ desktopItem ];
 
   meta = with lib; {
-    description = "A simple tool to grab updates for PS3 games, directly from Sony's servers using their updates API";
-    homepage = "";
+    description = "Simple tool to grab updates for PS3 games, directly from Sony's servers using their updates API";
+    homepage = "https://github.com/RainbowCookie32/rusty-psn/";
     license = licenses.mit;
     platforms = [ "x86_64-linux" ];
-    maintainers = with lib.maintainers; [ AngryAnt ];
+    maintainers = with maintainers; [ AngryAnt ];
   };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f557900c8a4f..afcd9b05b166 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -30214,7 +30214,7 @@ with pkgs;
 
   rusty-psn = callPackage ../applications/misc/rusty-psn {};
 
-  rusty-psn-gui = rusty-psn.override { gui = true; };
+  rusty-psn-gui = rusty-psn.override { withGui = true; };
 
   rymcast = callPackage ../applications/audio/rymcast {
     inherit (gnome) zenity;
