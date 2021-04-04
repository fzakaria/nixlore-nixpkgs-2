From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] mousai: init at 0.2.0
Date: Sun, 04 Apr 2021 19:42:42 +0000
Message-ID: <118498.patch.1abb65ae872c@nixpkgs.nixlore.dev>
In-Reply-To: <118498@nixpkgs.nixlore.dev>
References: <118498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118498/commits/1abb65ae872ca82c27f2962b322d12c36f1d3b02
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/mousai/default.nix | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/audio/mousai/default.nix b/pkgs/applications/audio/mousai/default.nix
index 4ce979dde9d7..fbcd6968fc6d 100644
--- a/pkgs/applications/audio/mousai/default.nix
+++ b/pkgs/applications/audio/mousai/default.nix
@@ -1,8 +1,8 @@
-{ fetchurl
-, stdenv
+{ lib
+, fetchurl
 , meson
 , ninja
-, pkgconfig
+, pkg-config
 , python3
 , wrapGAppsHook
 , gobject-introspection
@@ -15,7 +15,6 @@
 python3.pkgs.buildPythonApplication rec {
   pname = "mousai";
   version = "0.2.0";
-  strictDeps = false;
   format = "other";
 
   src = fetchurl {
@@ -26,7 +25,7 @@ python3.pkgs.buildPythonApplication rec {
   nativeBuildInputs = [
     meson
     ninja
-    pkgconfig
+    pkg-config
     wrapGAppsHook
     gobject-introspection
     python3
@@ -58,9 +57,8 @@ python3.pkgs.buildPythonApplication rec {
   meta = with lib; {
     description = "Simple application for identifying songs";
     homepage = "https://github.com/SeaDve/Mousai";
-    license = licenses.gpl3;
+    license = licenses.gpl3Plus;
     platforms = platforms.linux;
     maintainers = with maintainers; [ onny ];
   };
 }
-
