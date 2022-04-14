From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_2/2]_gnome-firmware:_3.34.0_=E2=86=92_42.1?=
Date: Thu, 14 Apr 2022 11:00:01 +0000
Message-ID: <168615.patch.df30f5b75bda@nixpkgs.nixlore.dev>
In-Reply-To: <168615@nixpkgs.nixlore.dev>
References: <168615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168615/commits/df30f5b75bdaae8dfd1316531c922277b22357f1
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/World/gnome-firmware/-/compare/3.34.0...3.36.0
https://gitlab.gnome.org/World/gnome-firmware/-/compare/3.36.0...41.0
https://gitlab.gnome.org/World/gnome-firmware/-/compare/41.0...42.1
---
 .../misc/gnome-firmware/default.nix           | 32 ++++++-------------
 1 file changed, 10 insertions(+), 22 deletions(-)

diff --git a/pkgs/applications/misc/gnome-firmware/default.nix b/pkgs/applications/misc/gnome-firmware/default.nix
index d8b88031501f..f3e32f195fc0 100644
--- a/pkgs/applications/misc/gnome-firmware/default.nix
+++ b/pkgs/applications/misc/gnome-firmware/default.nix
@@ -1,46 +1,34 @@
-{ lib, stdenv
+{ stdenv
+, lib
 , fetchFromGitLab
-, fetchpatch
 , appstream-glib
 , desktop-file-utils
 , fwupd
 , gettext
 , glib
-, gtk3
-, libsoup
+, gtk4
+, libadwaita
 , libxmlb
 , meson
 , ninja
 , pkg-config
 , systemd
 , help2man
-, wrapGAppsHook
+, wrapGAppsHook4
 }:
 
 stdenv.mkDerivation rec {
   pname = "gnome-firmware";
-  version = "3.34.0";
+  version = "42.1";
 
   src = fetchFromGitLab {
     domain = "gitlab.gnome.org";
     owner = "World";
     repo = "gnome-firmware";
     rev = version;
-    sha256 = "04pll0fzf4nr276kfw89r0524s6ppmls5rz4vq2j8c8gb50g0b6l";
+    sha256 = "9QZ98EElENWsME/jXoj9YJl2e+ipyLm0g4grQUwmnuE=";
   };
 
-  patches = [
-    # Fixes manual build
-    (fetchpatch {
-      url = "https://gitlab.gnome.org/World/gnome-firmware/commit/006b64dcb401d8c81a33222bc4be8274c23f3c9c.patch";
-      sha256 = "02303ip4ri5pv1bls8c0njb00qhn0jd0d8rmvsrig0fmacwfvc06";
-    })
-    (fetchpatch {
-      url = "https://gitlab.gnome.org/World/gnome-firmware/commit/c4f076f2c902080618e0c27dec924fd0019f68a3.patch";
-      sha256 = "1yfxd7qsg3gwpamg0m2sbcfrgks59w70r9728arrc4pwx1hia2q1";
-    })
-  ];
-
   nativeBuildInputs = [
     appstream-glib # for ITS rules
     desktop-file-utils
@@ -49,14 +37,14 @@ stdenv.mkDerivation rec {
     meson
     ninja
     pkg-config
-    wrapGAppsHook
+    wrapGAppsHook4
   ];
 
   buildInputs = [
     fwupd
     glib
-    gtk3
-    libsoup
+    gtk4
+    libadwaita
     libxmlb
     systemd
   ];
