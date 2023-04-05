From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_095/100]_epiphany:_44.rc_=E2=86=92_44.0?=
Date: Wed, 05 Apr 2023 11:14:19 +0000
Message-ID: <224806.patch.89f5891e166e@nixpkgs.nixlore.dev>
In-Reply-To: <224806@nixpkgs.nixlore.dev>
References: <224806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224806/commits/89f5891e166e73693d98c14c9dcdc0f80610b35c
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/epiphany/-/compare/44.rc...44.0

Changelog-Reviewed-By: Jan Tojnar <jtojnar@gmail.com>
---
 pkgs/desktops/gnome/core/epiphany/default.nix | 17 ++++-------------
 1 file changed, 4 insertions(+), 13 deletions(-)

diff --git a/pkgs/desktops/gnome/core/epiphany/default.nix b/pkgs/desktops/gnome/core/epiphany/default.nix
index 178eb444f81a..436c3ae13913 100644
--- a/pkgs/desktops/gnome/core/epiphany/default.nix
+++ b/pkgs/desktops/gnome/core/epiphany/default.nix
@@ -4,7 +4,6 @@
 , ninja
 , gettext
 , fetchurl
-, fetchpatch2
 , pkg-config
 , gtk4
 , glib
@@ -37,21 +36,13 @@
 
 stdenv.mkDerivation rec {
   pname = "epiphany";
-  version = "44.rc";
+  version = "44.0";
 
   src = fetchurl {
     url = "mirror://gnome/sources/${pname}/${lib.versions.major version}/${pname}-${version}.tar.xz";
-    sha256 = "33X7U1yAQbzvhNZSWGfVEjw58MaIUDxGBhTNs3Tp+Sk=";
+    sha256 = "qr3J3oDECQc2duAOFbqXGHcV5LhLx3b+htuG0PgUC7E=";
   };
 
-  patches = [
-    # Fix compatibility with WebkitGTk 2.39.91
-    (fetchpatch2 {
-      url = "https://gitlab.gnome.org/GNOME/epiphany/-/merge_requests/1295.patch";
-      hash = "sha256-xlgGaAzMYgwSty992EKWK5emkyZxyLoCw/HI+Uz74go=";
-    })
-  ];
-
   nativeBuildInputs = [
     desktop-file-utils
     gettext
@@ -97,8 +88,8 @@ stdenv.mkDerivation rec {
   # Tests need an X display
   mesonFlags = [
     "-Dunit_tests=disabled"
-  ] ++ lib.optionals (!withPantheon) [
-    "-Dgranite=disabled"
+  ] ++ lib.optionals withPantheon [
+    "-Dgranite=enabled"
   ];
 
   passthru = {
