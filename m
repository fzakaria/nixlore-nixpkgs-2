From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] xfce.xfce4-mailwatch-plugin: 1.3.0 -> 1.3.1
Date: Fri, 21 Apr 2023 15:26:22 +0000
Message-ID: <227455.patch.419d64586e5f@nixpkgs.nixlore.dev>
In-Reply-To: <227455@nixpkgs.nixlore.dev>
References: <227455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227455/commits/419d64586e5fec185b3acc99ed018666c691eedb
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.xfce.org/panel-plugins/xfce4-mailwatch-plugin/compare/xfce4-mailwatch-plugin-1.3.0...xfce4-mailwatch-plugin-1.3.1
---
 .../xfce4-mailwatch-plugin/default.nix        | 26 +++++++++++++++----
 1 file changed, 21 insertions(+), 5 deletions(-)

diff --git a/pkgs/desktops/xfce/panel-plugins/xfce4-mailwatch-plugin/default.nix b/pkgs/desktops/xfce/panel-plugins/xfce4-mailwatch-plugin/default.nix
index 1b06566170ae..0a3e4029b347 100644
--- a/pkgs/desktops/xfce/panel-plugins/xfce4-mailwatch-plugin/default.nix
+++ b/pkgs/desktops/xfce/panel-plugins/xfce4-mailwatch-plugin/default.nix
@@ -1,17 +1,30 @@
-{ lib, stdenv, fetchurl, pkg-config, intltool, xfce4-panel, libxfce4ui,
-  exo, gnutls, libgcrypt, gitUpdater }:
+{ lib
+, stdenv
+, fetchurl
+, pkg-config
+, intltool
+, xfce4-panel
+, libxfce4ui
+, libxfce4util
+, exo
+, glib
+, gtk3
+, gnutls
+, libgcrypt
+, gitUpdater
+}:
 
 let
   category = "panel-plugins";
 in
 
 stdenv.mkDerivation rec {
-  pname  = "xfce4-mailwatch-plugin";
-  version = "1.3.0";
+  pname = "xfce4-mailwatch-plugin";
+  version = "1.3.1";
 
   src = fetchurl {
     url = "mirror://xfce/src/${category}/${pname}/${lib.versions.majorMinor version}/${pname}-${version}.tar.bz2";
-    sha256 = "sha256-IPkevv0ogLJ/Qh93MRWzdA9n3iv2D+rOOEG/0aCcvi4=";
+    sha256 = "sha256-BUlk6f5MpmhIZACZHOHqAdB6rHuiNfSxTUqPfZgABGo=";
   };
 
   nativeBuildInputs = [
@@ -21,8 +34,11 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     libxfce4ui
+    libxfce4util
     xfce4-panel
     exo
+    glib
+    gtk3
     gnutls
     libgcrypt
   ];
