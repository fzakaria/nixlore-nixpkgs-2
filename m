From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_007/100]_gnome.gnome-maps:_42.3_=E2=86=92_43.alpha?=
Date: Thu, 08 Sep 2022 00:04:00 +0000
Message-ID: <190218.patch.2d0d37c9151f@nixpkgs.nixlore.dev>
In-Reply-To: <190218@nixpkgs.nixlore.dev>
References: <190218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190218/commits/2d0d37c9151fc82eb59b1688b7b75c1fd502c6b8
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/gnome-maps/-/compare/v42.3...v43.alpha

Co-Authored-By: Bobby Rong <rjl931189261@126.com>

Changelog-Reviewed-By: Jan Tojnar <jtojnar@gmail.com>
---
 .../desktops/gnome/apps/gnome-maps/default.nix | 18 ++++--------------
 1 file changed, 4 insertions(+), 14 deletions(-)

diff --git a/pkgs/desktops/gnome/apps/gnome-maps/default.nix b/pkgs/desktops/gnome/apps/gnome-maps/default.nix
index 1b419aa892e6..e3c8f35f7e3e 100644
--- a/pkgs/desktops/gnome/apps/gnome-maps/default.nix
+++ b/pkgs/desktops/gnome/apps/gnome-maps/default.nix
@@ -11,30 +11,25 @@
 , gobject-introspection
 , gdk-pixbuf
 , librest
-, librsvg
 , libgweather
 , geoclue2
 , wrapGAppsHook
-, folks
 , libchamplain
+, libsecret
 , libsoup
 , gsettings-desktop-schemas
-, webkitgtk
 , gjs
-, libgee
 , libhandy
 , geocode-glib
-, evolution-data-server
-, gnome-online-accounts
 }:
 
 stdenv.mkDerivation rec {
   pname = "gnome-maps";
-  version = "42.3";
+  version = "43.alpha";
 
   src = fetchurl {
     url = "mirror://gnome/sources/${pname}/${lib.versions.major version}/${pname}-${version}.tar.xz";
-    sha256 = "sha256-5FZGf6zzyP0QyThrXnTEPZWVrZ+3Ulf32gFK+YPWnNE=";
+    sha256 = "sha256-wFE9g8trmJ5HFZz4nHLnsIgejanl6kfI1+c2LY6uE5A=";
   };
 
   doCheck = true;
@@ -49,24 +44,19 @@ stdenv.mkDerivation rec {
   ];
 
   buildInputs = [
-    evolution-data-server
-    folks
     gdk-pixbuf
     geoclue2
     geocode-glib
     gjs
-    gnome-online-accounts
     gobject-introspection
     gsettings-desktop-schemas
     gtk3
     libchamplain
-    libgee
     libgweather
     libhandy
     librest
-    librsvg
+    libsecret
     libsoup
-    webkitgtk
   ];
 
   postPatch = ''
