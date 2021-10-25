From: "Thomas Torsney-Weir" <torsneyt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] imagej: fix crash with opening dialogs
Date: Mon, 25 Oct 2021 09:59:37 +0000
Message-ID: <142841.patch.6c3a04e54c1e@nixpkgs.nixlore.dev>
In-Reply-To: <142841@nixpkgs.nixlore.dev>
References: <142841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142841/commits/6c3a04e54c1ecc4907924ba3292c1ab9e761ea43
X-GitHub-Login: gabysbrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Standard build of imagej crashes with an error like:
`(java:20665): GLib-GIO-ERROR **: 11:44:24.105: No GSettings schemas are
installed on the system` when opening any dialog (e.g. open file menu).

This fixes that. Hat tip to @raboof for the idea from their solution to
the same problem in a different package
(https://github.com/NixOS/nixpkgs/pull/108216/commits/e0a2307c866818668badf3661e57f35d19f9dca8)
---
 pkgs/applications/graphics/imagej/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/graphics/imagej/default.nix b/pkgs/applications/graphics/imagej/default.nix
index 0dbc2d5d4e14..3f2b4fee3430 100644
--- a/pkgs/applications/graphics/imagej/default.nix
+++ b/pkgs/applications/graphics/imagej/default.nix
@@ -1,11 +1,13 @@
 { lib
 , stdenv
 , fetchurl
+, glib
 , jre
 , unzip
 , makeWrapper
 , makeDesktopItem
 , copyDesktopItems
+, wrapGAppsHook
 }:
 
 let
@@ -21,7 +23,7 @@ in stdenv.mkDerivation rec {
     url = "https://wsr.imagej.net/distros/cross-platform/ij${version}.zip";
     sha256 = "sha256-MGuUdUDuW3s/yGC68rHr6xxzmYScUjdXRawDpc1UQqw=";
   };
-  nativeBuildInputs = [ copyDesktopItems makeWrapper unzip ];
+  nativeBuildInputs = [ copyDesktopItems makeWrapper unzip glib wrapGAppsHook ];
   desktopItems = lib.optionals stdenv.isLinux [
     (makeDesktopItem {
       name = "ImageJ";
