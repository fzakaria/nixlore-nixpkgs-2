From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] remove geoclueSupport and reportLocationToMozilla flags
Date: Thu, 01 Sep 2022 20:20:44 +0000
Message-ID: <189344.patch.926f3e6429a7@nixpkgs.nixlore.dev>
In-Reply-To: <189344@nixpkgs.nixlore.dev>
References: <189344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189344/commits/926f3e6429a7890d1a65f2c7ada97571295f34ad
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/mepo/default.nix | 19 ++++---------------
 1 file changed, 4 insertions(+), 15 deletions(-)

diff --git a/pkgs/applications/misc/mepo/default.nix b/pkgs/applications/misc/mepo/default.nix
index 5eb014fe3559..759f45e7bab0 100644
--- a/pkgs/applications/misc/mepo/default.nix
+++ b/pkgs/applications/misc/mepo/default.nix
@@ -16,13 +16,6 @@
 , xdotool
 , bemenu
 , withX11 ? false
-
-# transmits user's location without asking first
-, geoclueSupport ? false, geoclue2
-
-# transmits user's location without asking first
-, reportLocationToMozilla ? false
-
 , gpsdSupport ? true, gpsd
 }:
 
@@ -39,9 +32,11 @@ in stdenv.mkDerivation rec {
     hash = "sha256-V8NdlDnj6nyC7pAPu76tMbw//5LqgPcd0jOKSsvx9ZU=";
   };
 
-  patches = lib.optionals (!reportLocationToMozilla) [
+  patches = [
+    # mepo 0.5 transmits user's location to third parties without asking first;
+    # these patches preserve the 0.4 behavior while we work with them to come up
+    # with an opt-in mechanism.
     ./dont-report-user-location-to-mozilla-without-asking.patch
-  ] ++ lib.optionals (!geoclueSupport) [
     ./dont-report-user-location-to-geoclue-without-asking.patch
   ];
 
@@ -49,11 +44,6 @@ in stdenv.mkDerivation rec {
     substituteInPlace \
       scripts/mepo_ui_menu_user_pin_updater.sh \
       --replace gpspipe ${gpsd}/bin/gpspipe
-  '' + lib.optionalString geoclueSupport ''
-    substituteInPlace \
-      scripts/mepo_ui_menu_user_pin_updater.sh \
-      --replace /usr/libexec/geoclue-2.0/demos/ \
-                ${geoclue2}/libexec/geoclue-2.0/demos/
   '';
 
   nativeBuildInputs = [ pkg-config zig makeWrapper ];
@@ -61,7 +51,6 @@ in stdenv.mkDerivation rec {
   buildInputs = [
     curl SDL2 SDL2_gfx SDL2_image SDL2_ttf inconsolata-nerdfont jq ncurses
   ] ++ menuInputs
-    ++ lib.optional geoclueSupport geoclue2
     ++ lib.optional gpsdSupport gpsd;
 
   preBuild = ''
