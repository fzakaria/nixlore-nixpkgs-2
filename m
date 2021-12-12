From: "Alexander Nortung" <alex_nortung@live.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] nordzy-icon-theme: etc
Date: Sun, 12 Dec 2021 23:18:15 +0000
Message-ID: <150488.patch.236074ea7598@nixpkgs.nixlore.dev>
In-Reply-To: <150488@nixpkgs.nixlore.dev>
References: <150488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150488/commits/236074ea759894518beda3eb0ef91070bdfdf0e9
X-GitHub-Login: Alexnortung
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

set platforms to all, and added nordzy-theme-name argument
---
 pkgs/data/icons/nordzy-icon-theme/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/data/icons/nordzy-icon-theme/default.nix b/pkgs/data/icons/nordzy-icon-theme/default.nix
index 2c8813ce5df3..5c06b5c8767b 100644
--- a/pkgs/data/icons/nordzy-icon-theme/default.nix
+++ b/pkgs/data/icons/nordzy-icon-theme/default.nix
@@ -3,6 +3,7 @@
 , lib
 , bash
 , gtk3
+, nordzy-theme-name ? "Nordzy"
 , nordzy-themes ? [ "all" ] # Override this to only install selected themes
 }:
 
@@ -23,8 +24,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ gtk3 ];
 
   postPatch = ''
-    substituteInPlace install.sh \
-      --replace /bin/bash ${bash}/bin/bash
+    patchShebangs install.sh
   '';
 
   installPhase = ''
@@ -32,7 +32,7 @@ stdenv.mkDerivation rec {
 
     mkdir -p $out/share/icons
     ./install.sh --dest $out/share/icons \
-      -n Nordzy \
+      -n ${nordzy-theme-name} \
       -t ${themes-arg-string}
 
     runHook postInstall
@@ -44,7 +44,7 @@ stdenv.mkDerivation rec {
     description = "A free and open source icon theme using the Nord color palette and based on WhiteSur and Numix Icon Theme";
     homepage = "https://github.com/alvatip/Nordzy-icon";
     license = licenses.gpl3;
-    platforms = [ "x86_64-linux" ];
+    platforms = platforms.all;
     maintainers = with maintainers; [
       alexnortung
     ];
