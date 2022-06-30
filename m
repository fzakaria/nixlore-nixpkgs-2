From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] arandr: refactor derivation
Date: Thu, 30 Jun 2022 20:09:34 +0000
Message-ID: <179747.patch.ece1a9fe66e8@nixpkgs.nixlore.dev>
In-Reply-To: <179747@nixpkgs.nixlore.dev>
References: <179747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179747/commits/ece1a9fe66e849dae0a081b38d08b9111acf0cd6
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/X11/arandr/default.nix | 20 ++++++++++++--------
 1 file changed, 12 insertions(+), 8 deletions(-)

diff --git a/pkgs/tools/X11/arandr/default.nix b/pkgs/tools/X11/arandr/default.nix
index 4e4146a55994..0d8303c0df46 100644
--- a/pkgs/tools/X11/arandr/default.nix
+++ b/pkgs/tools/X11/arandr/default.nix
@@ -1,22 +1,26 @@
-{ lib, fetchurl, python3Packages
-, gobject-introspection, gsettings-desktop-schemas, gtk3
-, wrapGAppsHook, xrandr
+{ lib
+, fetchurl
+, python3Packages
+, gobject-introspection
+, gsettings-desktop-schemas
+, gtk3
+, wrapGAppsHook
+, xrandr
 }:
 
 let
   inherit (python3Packages) buildPythonApplication docutils pygobject3;
+in
+buildPythonApplication rec {
   pname = "arandr";
   version = "0.1.10";
-  name = "${pname}-${version}";
-in buildPythonApplication rec {
-  inherit pname version;
 
   src = fetchurl {
-    url = "https://christian.amsuess.com/tools/arandr/files/${name}.tar.gz";
+    url = "https://christian.amsuess.com/tools/arandr/files/${pname}-${version}.tar.gz";
     sha256 = "135q0llvm077jil2fr92ssw3p095m4r8jfj0lc5rr3m71n4srj6v";
   };
 
-  patchPhase = ''
+  preBuild = ''
     rm -rf data/po/*
   '';
 
