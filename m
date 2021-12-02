From: "zseri" <zseri.devel@ytrizja.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] xdg-desktop-portal: sort argument/package lists
Date: Thu, 02 Dec 2021 09:57:25 +0000
Message-ID: <148257.patch.bf664d85b490@nixpkgs.nixlore.dev>
In-Reply-To: <148257@nixpkgs.nixlore.dev>
References: <148257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148257/commits/bf664d85b490e7ca652b3f8e27bf3a9459a84ccc
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/xdg-desktop-portal/default.nix  | 39 ++++++++++---------
 1 file changed, 20 insertions(+), 19 deletions(-)

diff --git a/pkgs/development/libraries/xdg-desktop-portal/default.nix b/pkgs/development/libraries/xdg-desktop-portal/default.nix
index 16ede7f511f2..fa3bc91c9f68 100644
--- a/pkgs/development/libraries/xdg-desktop-portal/default.nix
+++ b/pkgs/development/libraries/xdg-desktop-portal/default.nix
@@ -1,21 +1,22 @@
-{ stdenv
-, lib
-, fetchFromGitHub
-, nixosTests
-, substituteAll
-, autoreconfHook
-, pkg-config
-, libxml2
-, glib
-, pipewire
-, flatpak
-, gsettings-desktop-schemas
+{ lib
 , acl
+, autoreconfHook
 , dbus
+, fetchFromGitHub
+, fetchpatch
+, flatpak
 , fuse
-, libportal
 , geoclue2
+, glib
+, gsettings-desktop-schemas
 , json-glib
+, libportal
+, libxml2
+, nixosTests
+, pipewire
+, pkg-config
+, stdenv
+, substituteAll
 , wrapGAppsHook
 }:
 
@@ -42,22 +43,22 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [
     autoreconfHook
-    pkg-config
     libxml2
+    pkg-config
     wrapGAppsHook
   ];
 
   buildInputs = [
-    glib
-    pipewire
-    flatpak
     acl
     dbus
-    geoclue2
+    flatpak
     fuse
-    libportal
+    geoclue2
+    glib
     gsettings-desktop-schemas
     json-glib
+    libportal
+    pipewire
   ];
 
   configureFlags = [
