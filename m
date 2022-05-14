From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] {xfce4-{windowck-plugin,i3-workspaces-plugin},pragha}: fix build
Date: Sat, 14 May 2022 21:46:07 +0000
Message-ID: <173065.patch.b4fb61ff2c26@nixpkgs.nixlore.dev>
In-Reply-To: <173065@nixpkgs.nixlore.dev>
References: <173065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173065/commits/b4fb61ff2c263a52fa00669708403a4d8f006a25
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

by adding libtool to nativeBuildInputs because its not propagated by
xfce4-dev-tools anymore
---
 pkgs/applications/audio/pragha/default.nix                   | 2 ++
 .../panel-plugins/xfce4-i3-workspaces-plugin/default.nix     | 5 ++++-
 .../xfce/panel-plugins/xfce4-windowck-plugin/default.nix     | 4 +++-
 3 files changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/audio/pragha/default.nix b/pkgs/applications/audio/pragha/default.nix
index da5a64f708eb..f6dc17c48762 100644
--- a/pkgs/applications/audio/pragha/default.nix
+++ b/pkgs/applications/audio/pragha/default.nix
@@ -16,6 +16,7 @@
 , libpeas
 , libcddb
 , libcdio
+, libtool
 , gst_all_1, withGstPlugins ? true
 , glyr, withGlyr ? true
 , liblastfmSF, withLastfm ? true
@@ -49,6 +50,7 @@ mkDerivation rec {
     intltool
     pkg-config
     xfce.xfce4-dev-tools
+    libtool
     desktop-file-utils
     installShellFiles
   ];
diff --git a/pkgs/desktops/xfce/panel-plugins/xfce4-i3-workspaces-plugin/default.nix b/pkgs/desktops/xfce/panel-plugins/xfce4-i3-workspaces-plugin/default.nix
index a65444f22786..9a8c7e037528 100644
--- a/pkgs/desktops/xfce/panel-plugins/xfce4-i3-workspaces-plugin/default.nix
+++ b/pkgs/desktops/xfce/panel-plugins/xfce4-i3-workspaces-plugin/default.nix
@@ -1,6 +1,6 @@
 { lib, stdenv, fetchFromGitHub, pkg-config, intltool, gtk3
 , libxfce4ui, libxfce4util, xfconf, xfce4-dev-tools, xfce4-panel
-, i3ipc-glib
+, i3ipc-glib, libtool, glib
 }:
 
 stdenv.mkDerivation rec {
@@ -17,6 +17,9 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [
     pkg-config
     intltool
+    libtool
+    xfce4-dev-tools
+    glib
   ];
 
   buildInputs = [
diff --git a/pkgs/desktops/xfce/panel-plugins/xfce4-windowck-plugin/default.nix b/pkgs/desktops/xfce/panel-plugins/xfce4-windowck-plugin/default.nix
index 5e5e6c8aa694..8a99b1d85ba2 100644
--- a/pkgs/desktops/xfce/panel-plugins/xfce4-windowck-plugin/default.nix
+++ b/pkgs/desktops/xfce/panel-plugins/xfce4-windowck-plugin/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchFromGitHub, pkg-config, intltool, python3, imagemagick, libwnck, libxfce4ui, xfce4-panel, xfconf, xfce4-dev-tools, xfce, gitUpdater }:
+{ lib, stdenv, fetchFromGitHub, pkg-config, intltool, python3, imagemagick, libwnck, libxfce4ui, xfce4-panel, xfconf, xfce4-dev-tools, xfce, gitUpdater, libtool }:
 
 stdenv.mkDerivation rec {
   pname  = "xfce4-windowck-plugin";
@@ -14,6 +14,8 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [
     pkg-config
     intltool
+    libtool
+    xfce4-dev-tools
   ];
 
   buildInputs = [
