From: "James Earl Douglas" <james@earldouglas.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] Apply suggestions from code review
Date: Tue, 10 Nov 2020 22:29:01 +0000
Message-ID: <103355.patch.e50353238c46@nixpkgs.nixlore.dev>
In-Reply-To: <103355@nixpkgs.nixlore.dev>
References: <103355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103355/commits/e50353238c4646df26a7fdc79c7120c66848e11e
X-GitHub-Login: earldouglas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/tools/misc/archi/default.nix | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/pkgs/tools/misc/archi/default.nix b/pkgs/tools/misc/archi/default.nix
index fbfb48174c1a..41562ccbf711 100644
--- a/pkgs/tools/misc/archi/default.nix
+++ b/pkgs/tools/misc/archi/default.nix
@@ -6,7 +6,6 @@
 }:
 
 stdenv.mkDerivation rec {
-
   pname = "Archi";
   version = "4.7.1";
 
@@ -35,14 +34,12 @@ stdenv.mkDerivation rec {
   installPhase =
     if stdenv.hostPlatform.system == "x86_64-linux" then
       ''
-        for i in configuration features p2 plugins Archi.ini Archi
-        do
-          mkdir -p $out/bin
-          cp -rf $i $out/bin/
+      mkdir -p $out/bin
+        for f in configuration features p2 plugins Archi.ini Archi; do
+          cp $f $out/bin/
         done
 
         install -D -m755 Archi $out/bin/Archi
-        rm Archi
       ''
     else
       ''
@@ -58,7 +55,7 @@ stdenv.mkDerivation rec {
     '';
     homepage = "https://www.archimatetool.com/";
     license = licenses.mit;
-    platforms = platforms.linux;
+    platforms = platforms.linux ++ platforms.darwin;
     maintainers = with maintainers; [ earldouglas SuperSandro2000 ];
   };
 }
