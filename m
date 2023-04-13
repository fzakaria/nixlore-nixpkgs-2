From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_gnome.cheese:_43.0_=E2=86=92_44.0?=
Date: Thu, 13 Apr 2023 02:12:12 +0000
Message-ID: <225960.patch.6293f5f6de78@nixpkgs.nixlore.dev>
In-Reply-To: <225960@nixpkgs.nixlore.dev>
References: <225960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225960/commits/6293f5f6de78a0fc9ee72ca37a46432355fbd583
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/cheese/-/compare/43.0...44.0
---
 pkgs/desktops/gnome/apps/cheese/default.nix | 11 ++---------
 1 file changed, 2 insertions(+), 9 deletions(-)

diff --git a/pkgs/desktops/gnome/apps/cheese/default.nix b/pkgs/desktops/gnome/apps/cheese/default.nix
index 68d94abb33b6..df031db88d06 100644
--- a/pkgs/desktops/gnome/apps/cheese/default.nix
+++ b/pkgs/desktops/gnome/apps/cheese/default.nix
@@ -28,19 +28,18 @@
 , meson
 , ninja
 , dbus
-, python3
 , pipewire
 }:
 
 stdenv.mkDerivation rec {
   pname = "cheese";
-  version = "43.0";
+  version = "44.0";
 
   outputs = [ "out" "man" "devdoc" ];
 
   src = fetchurl {
     url = "mirror://gnome/sources/cheese/${lib.versions.major version}/${pname}-${version}.tar.xz";
-    sha256 = "dFdMSjwycyfxotbQs/k3vir7B6YVm21425wZLeZmfws=";
+    sha256 = "3yf/abII9Nz7fYb/YgqT+ThP3G/hBaP0rpO0OO+r9Fw=";
   };
 
   nativeBuildInputs = [
@@ -55,7 +54,6 @@ stdenv.mkDerivation rec {
     meson
     ninja
     pkg-config
-    python3
     vala
     wrapGAppsHook
     glib # for glib-compile-schemas
@@ -80,11 +78,6 @@ stdenv.mkDerivation rec {
     pipewire # PipeWire provides a gstreamer plugin for using PipeWire for video
   ];
 
-  postPatch = ''
-    chmod +x meson_post_install.py
-    patchShebangs meson_post_install.py
-  '';
-
   preFixup = ''
     gappsWrapperArgs+=(
       # Effects
