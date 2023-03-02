From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/12] gsettings-desktop-schemas: re-disable introspection if no emulator
Date: Thu, 02 Mar 2023 12:01:06 +0000
Message-ID: <219155.patch.7c643c33121f@nixpkgs.nixlore.dev>
In-Reply-To: <219155@nixpkgs.nixlore.dev>
References: <219155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219155/commits/7c643c33121fd54162f7e81c148b776e903c05d2
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

e.g. when cross compiling from Linux to FreeBSD.

Fixes: 24723644acd ("gsettings-desktop-schemas: build gir when cross")
---
 .../libraries/gsettings-desktop-schemas/default.nix        | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/libraries/gsettings-desktop-schemas/default.nix b/pkgs/development/libraries/gsettings-desktop-schemas/default.nix
index 7431ca1f82a3..c21b3a3e5355 100644
--- a/pkgs/development/libraries/gsettings-desktop-schemas/default.nix
+++ b/pkgs/development/libraries/gsettings-desktop-schemas/default.nix
@@ -3,6 +3,8 @@
 , pkg-config
 , glib
 , gobject-introspection
+, buildPackages
+, withIntrospection ? stdenv.hostPlatform.emulatorAvailable buildPackages
 , meson
 , ninja
 , python3
@@ -27,9 +29,14 @@ stdenv.mkDerivation rec {
     ninja
     pkg-config
     python3
+  ] ++ lib.optionals withIntrospection [
     gobject-introspection
   ];
 
+  mesonFlags = [
+    (lib.mesonBool "introspection" withIntrospection)
+  ];
+
   postPatch = ''
     chmod +x build-aux/meson/post-install.py
     patchShebangs build-aux/meson/post-install.py
