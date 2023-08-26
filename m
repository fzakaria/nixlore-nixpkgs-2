From: "John Garcia" <jgarcia3788@yahoo.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] remnote: Refactor code to install desktop and icon files
Date: Sat, 26 Aug 2023 08:14:44 +0000
Message-ID: <251546.patch.d09003c93aa5@nixpkgs.nixlore.dev>
In-Reply-To: <251546@nixpkgs.nixlore.dev>
References: <251546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251546/commits/d09003c93aa599c9ca354b5cb10664e14ffb1f36
X-GitHub-Login: chewblacka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/remnote/default.nix | 64 ++++++++++++++--------
 1 file changed, 41 insertions(+), 23 deletions(-)

diff --git a/pkgs/applications/misc/remnote/default.nix b/pkgs/applications/misc/remnote/default.nix
index d146e7613ae90..c842053ba29b7 100644
--- a/pkgs/applications/misc/remnote/default.nix
+++ b/pkgs/applications/misc/remnote/default.nix
@@ -1,27 +1,45 @@
-{ lib, fetchurl, appimageTools, makeDesktopItem }:
-
-appimageTools.wrapType2 rec {
-  pname = "remnote";
-  version = "1.12.18";
-  src = fetchurl {
-    url = "https://download.remnote.io/remnote-desktop/RemNote-${version}.AppImage";
-    sha256 = "sha256-z/LTsX65rN+AJbpCTzIabpgUadFe6SnRRDKOkexZyjQ=";
-  };
-  icon = fetchurl {
-    url = "https://www.remnote.io/icon.png";
-    sha256 = "sha256-r5D7fNefKPdjtmV7f/88Gn3tqeEG8LGuD4nHI/sCk94=";
-  };
-  desktopItem = makeDesktopItem {
-    type = "Application";
-    name = "remnote";
-    desktopName = "RemNote";
-    comment = "Spaced Repetition";
-    icon = "remnote";
-    exec = "remnote %u";
-    categories = [ "Office" ];
-    mimeTypes = [ "x-scheme-handler/remnote" "x-scheme-handler/rn" ];
-  };
+{ lib, fetchurl, appimageTools, stdenv, makeDesktopItem }:
 
+let
+pname = "remnote";
+version = "1.12.18";
+src = fetchurl {
+  url = "https://download.remnote.io/remnote-desktop/RemNote-${version}.AppImage";
+  sha256 = "sha256-z/LTsX65rN+AJbpCTzIabpgUadFe6SnRRDKOkexZyjQ=";
+};
+icon = fetchurl {
+  url = "https://www.remnote.io/icon.png";
+  sha256 = "sha256-r5D7fNefKPdjtmV7f/88Gn3tqeEG8LGuD4nHI/sCk94=";
+};
+appexec = appimageTools.wrapType2 {
+  inherit pname version src;
+};
+desktopItem = makeDesktopItem {
+  type = "Application";
+  name = "remnote";
+  desktopName = "RemNote";
+  comment = "Spaced Repetition";
+  icon = "remnote";
+  exec = "remnote %u";
+  categories = [ "Office" ];
+  mimeTypes = [ "x-scheme-handler/remnote" "x-scheme-handler/rn" ];
+};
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
