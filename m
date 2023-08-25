From: "John Garcia" <jgarcia3788@yahoo.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] Refactored code using stdenv to create desktop and icon files
Date: Fri, 25 Aug 2023 21:50:54 +0000
Message-ID: <251459.patch.89c1427c2c5d@nixpkgs.nixlore.dev>
In-Reply-To: <251459@nixpkgs.nixlore.dev>
References: <251459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251459/commits/89c1427c2c5d53127710c9d4e5b434d837dec733
X-GitHub-Login: chewblacka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/remnote/default.nix | 28 ++++++++++++++++++----
 1 file changed, 23 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/misc/remnote/default.nix b/pkgs/applications/misc/remnote/default.nix
index d0ee454a9ce96..6634df97d3e0a 100644
--- a/pkgs/applications/misc/remnote/default.nix
+++ b/pkgs/applications/misc/remnote/default.nix
@@ -1,6 +1,6 @@
-{ lib, fetchurl, appimageTools, mkDesktopItem }:
+{ lib, fetchurl, appimageTools, mkDesktopItem, stdenv }:
 
-appimageTools.wrapType2 rec {
+let
   pname = "remnote";
   version = "1.12.18";
   src = fetchurl {
@@ -11,7 +11,10 @@ appimageTools.wrapType2 rec {
     url = "https://www.remnote.io/remnote.png";
     sha256 = "sha256-BylzKYH4Kk4N6AI1FrvOtpZEpRSUqBy3zuHh+XMjhA4=";
   };
-  desktopItem = makeDesktopItem {
+  appexec = appimageTools.wrapType2 {
+    inherit pname version src;
+  };
+  desktopItem = mkDesktopItem {
     type = "Application";
     name = "remnote";
     desktopName = "RemNote";
@@ -21,7 +24,22 @@ appimageTools.wrapType2 rec {
     categories = [ "Office" ];
     mimeTypes = [ "x-scheme-handler/remnote" "x-scheme-handler/rn" ];
   };
-
+in
+stdenv.mkDerivation { 
+  inherit pname version src;
+  dontUnpack = true;
+  dontConfigure = true;
+  dontBuild = true;
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/bin
+    install ${appexec}/bin/remnote-${version} $out/bin/remnote
+    mkdir -p $out/share/applications
+    install -D "${desktopItem}/share/applications/"* -t $out/share/applications/
+    mkdir -p $out/share/pixmaps
+    install ${icon} $out/share/pixmaps/remnote.png
+    runHook postInstall
+  ''; 
   meta = with lib; {
     description = "A note-taking application focused on learning and productivity";
     homepage = "https://remnote.com/";
@@ -29,4 +47,4 @@ appimageTools.wrapType2 rec {
     license = licenses.unfree;
     platforms = platforms.linux;
   };
-}
+}
\ No newline at end of file
