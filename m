From: "Raphael Robatsch" <raphael-git@tapesoftware.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libportal-qt5: fix build
Date: Mon, 28 Nov 2022 18:34:13 +0000
Message-ID: <203488.patch.c2947c8d9c89@nixpkgs.nixlore.dev>
In-Reply-To: <203488@nixpkgs.nixlore.dev>
References: <203488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203488/commits/c2947c8d9c89aa332eecddbec13ed4d84b47af5b
X-GitHub-Login: raphaelr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- The qt5 variant requires qtx11extras
- Building the devdocs requires gobject-introspection, so
  unconditionally add it as a dependency.
---
 pkgs/development/libraries/libportal/default.nix | 11 +++++++----
 pkgs/top-level/all-packages.nix                  |  4 +++-
 2 files changed, 10 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/libraries/libportal/default.nix b/pkgs/development/libraries/libportal/default.nix
index 005bc2126652..5e52976eb5d8 100644
--- a/pkgs/development/libraries/libportal/default.nix
+++ b/pkgs/development/libraries/libportal/default.nix
@@ -11,7 +11,8 @@
 , glib
 , gtk3
 , gtk4
-, libsForQt5
+, qtbase
+, qtx11extras
 , variant ? null
 }:
 
@@ -49,8 +50,8 @@ stdenv.mkDerivation rec {
     ninja
     pkg-config
     gi-docgen
-  ] ++ lib.optionals (variant != "qt5") [
     gobject-introspection
+  ] ++ lib.optionals (variant != "qt5") [
     vala
   ];
 
@@ -61,15 +62,17 @@ stdenv.mkDerivation rec {
   ] ++ lib.optionals (variant == "gtk4") [
     gtk4
   ] ++ lib.optionals (variant == "qt5") [
-    libsForQt5.qtbase
+    qtbase
+    qtx11extras
   ];
 
   mesonFlags = [
     "-Dbackends=${lib.optionalString (variant != null) variant}"
     "-Dvapi=${if variant != "qt5" then "true" else "false"}"
-    "-Dintrospection=${if variant != "qt5" then "true" else "false"}"
   ];
 
+  dontWrapQtApps = true;
+
   postFixup = ''
     # Cannot be in postInstall, otherwise _multioutDocs hook in preFixup will move right back.
     moveToOutput "share/doc" "$devdoc"
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e4c0d5a0bb52..98aae96a9395 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9010,7 +9010,9 @@ with pkgs;
 
   libpointmatcher = callPackage ../development/libraries/libpointmatcher { };
 
-  libportal = callPackage ../development/libraries/libportal { };
+  libportal = callPackage ../development/libraries/libportal {
+    inherit (libsForQt5) qtbase qtx11extras;
+  };
   libportal-gtk3 = libportal.override { variant = "gtk3"; };
   libportal-gtk4 = libportal.override { variant = "gtk4"; };
   libportal-qt5 = libportal.override { variant = "qt5"; };
