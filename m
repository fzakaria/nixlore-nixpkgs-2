From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_3/6]_libqrtr-glib:_1.0.0_=E2=86=92_1.2.2?=
Date: Thu, 12 May 2022 19:25:39 +0000
Message-ID: <172742.patch.e9e726b45971@nixpkgs.nixlore.dev>
In-Reply-To: <172742@nixpkgs.nixlore.dev>
References: <172742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172742/commits/e9e726b4597104af63531bdee8fa7cc062d6821c
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://lists.freedesktop.org/archives/libqmi-devel/2021-November/003721.html
https://lists.freedesktop.org/archives/libqmi-devel/2022-February/003762.html
---
 .../libraries/libqrtr-glib/default.nix        | 21 ++++++++++++-------
 1 file changed, 14 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/libraries/libqrtr-glib/default.nix b/pkgs/development/libraries/libqrtr-glib/default.nix
index aefc61f1ccf7..e7445468ecc3 100644
--- a/pkgs/development/libraries/libqrtr-glib/default.nix
+++ b/pkgs/development/libraries/libqrtr-glib/default.nix
@@ -1,6 +1,8 @@
 { lib
 , stdenv
-, fetchurl
+, fetchFromGitLab
+, meson
+, ninja
 , pkg-config
 , gobject-introspection
 , gtk-doc
@@ -11,13 +13,16 @@
 
 stdenv.mkDerivation rec {
   pname = "libqrtr-glib";
-  version = "1.0.0";
+  version = "1.2.2";
 
   outputs = [ "out" "dev" "devdoc" ];
 
-  src = fetchurl {
-    url = "https://www.freedesktop.org/software/libqmi/${pname}-${version}.tar.xz";
-    sha256 = "MNh5sq3m+PRh3vOmd3VdtcAji6v2iNXIPAOz5qvjXO4=";
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    owner = "mobile-broadband";
+    repo = "libqrtr-glib";
+    rev = version;
+    sha256 = "kHLrOXN6wgBrHqipo2KfAM5YejS0/bp7ziBSpt0s1i0=";
   };
 
   strictDeps = true;
@@ -27,6 +32,8 @@ stdenv.mkDerivation rec {
   ];
 
   nativeBuildInputs = [
+    meson
+    ninja
     pkg-config
     gobject-introspection
     gtk-doc
@@ -38,8 +45,8 @@ stdenv.mkDerivation rec {
     glib
   ];
 
-  configureFlags = lib.optionals (stdenv.buildPlatform == stdenv.hostPlatform) [
-    "--enable-gtk-doc"
+  mesonFlags = lib.optionals (stdenv.buildPlatform != stdenv.hostPlatform) [
+    "-Dgtk_doc=false"
   ];
 
   meta = with lib; {
