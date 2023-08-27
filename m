From: "John Garcia" <jgarcia3788@yahoo.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] remnote: change to finalAttrs idiom
Date: Sun, 27 Aug 2023 13:20:42 +0000
Message-ID: <251774.patch.1f544402befa@nixpkgs.nixlore.dev>
In-Reply-To: <251774@nixpkgs.nixlore.dev>
References: <251774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251774/commits/1f544402befa7866763cdfc04cae645f1c5116fd
X-GitHub-Login: chewblacka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/remnote/default.nix | 23 +++++++++++++---------
 1 file changed, 14 insertions(+), 9 deletions(-)

diff --git a/pkgs/applications/misc/remnote/default.nix b/pkgs/applications/misc/remnote/default.nix
index a67224dea255a..1a2ccae164d29 100644
--- a/pkgs/applications/misc/remnote/default.nix
+++ b/pkgs/applications/misc/remnote/default.nix
@@ -1,18 +1,23 @@
 { lib, stdenv, fetchurl, appimageTools, makeDesktopItem }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: let
+  inherit (finalAttrs) pname version src appexec icon desktopItem;
+
+in
+{
   pname = "remnote";
   version = "1.12.22";
+
   src = fetchurl {
     url = "https://download.remnote.io/remnote-desktop/RemNote-${version}.AppImage";
-    sha256 = "sha256-lsTs9Xf0gDRvHQkteNu2JK2eZvF7XK0ryZZgMwTRWvk=";
+    hash = "sha256-lsTs9Xf0gDRvHQkteNu2JK2eZvF7XK0ryZZgMwTRWvk=";
   };
   appexec = appimageTools.wrapType2 {
     inherit pname version src;
   };
   icon = fetchurl {
     url = "https://www.remnote.io/icon.png";
-    sha256 = "sha256-r5D7fNefKPdjtmV7f/88Gn3tqeEG8LGuD4nHI/sCk94=";
+    hash = "sha256-r5D7fNefKPdjtmV7f/88Gn3tqeEG8LGuD4nHI/sCk94=";
   };
   desktopItem = makeDesktopItem {
     type = "Application";
@@ -29,12 +34,11 @@ stdenv.mkDerivation rec {
   dontBuild = true;
   installPhase = ''
     runHook preInstall
-    mkdir -p $out/bin
-    install ${appexec}/bin/remnote-${version} $out/bin/remnote
-    mkdir -p $out/share/applications
+
+    install -D ${appexec}/bin/remnote-${version} $out/bin/remnote
     install -D "${desktopItem}/share/applications/"* -t $out/share/applications/
-    mkdir -p $out/share/pixmaps
-    install ${icon} $out/share/pixmaps/remnote.png
+    install -D ${icon} $out/share/pixmaps/remnote.png
+
     runHook postInstall
   '';
   meta = with lib; {
@@ -43,5 +47,6 @@ stdenv.mkDerivation rec {
     maintainers = with maintainers; [ max-niederman jgarcia ];
     license = licenses.unfree;
     platforms = [ "x86_64-linux" ];
+    mainProgram = "remnote";
   };
-}
+})
