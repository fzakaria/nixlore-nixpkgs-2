From: "SharzyL" <me@sharzy.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] wpsoffice: no steam-run
Date: Wed, 03 May 2023 03:48:05 +0000
Message-ID: <229588.patch.c5b27785cb7c@nixpkgs.nixlore.dev>
In-Reply-To: <229588@nixpkgs.nixlore.dev>
References: <229588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229588/commits/c5b27785cb7cb1f9849a43275e70170f195f8097
X-GitHub-Login: SharzyL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/wpsoffice/default.nix | 11 ++---------
 1 file changed, 2 insertions(+), 9 deletions(-)

diff --git a/pkgs/applications/office/wpsoffice/default.nix b/pkgs/applications/office/wpsoffice/default.nix
index f90dc8fdcaf2..823c4c55114f 100644
--- a/pkgs/applications/office/wpsoffice/default.nix
+++ b/pkgs/applications/office/wpsoffice/default.nix
@@ -1,6 +1,5 @@
 { lib
 , stdenv
-, mkDerivation
 , fetchurl
 , dpkg
 , wrapGAppsHook
@@ -13,7 +12,6 @@
 , libtiff
 , cups
 , xorg
-, steam-run
 , makeWrapper
 , useChineseVersion ? false
 }:
@@ -54,9 +52,10 @@ stdenv.mkDerivation rec {
     nspr
     mesa
     libtiff
-    cups.lib
   ];
 
+  runtimeDependencies = [ cups.lib ];
+
   installPhase = ''
     runHook preInstall
     prefix=$out/opt/kingsoft/wps-office
@@ -71,12 +70,6 @@ stdenv.mkDerivation rec {
       substituteInPlace $i \
         --replace /usr/bin $out/bin
     done
-    for i in wps wpp et wpspdf; do
-      mv $out/bin/$i $out/bin/.$i-orig
-      makeWrapper ${steam-run}/bin/steam-run $out/bin/$i \
-        --add-flags $out/bin/.$i-orig \
-        --argv0 $i
-    done
     runHook postInstall
   '';
 
