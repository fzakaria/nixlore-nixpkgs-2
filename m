From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_041/100]_gnome.devhelp:_40.1_=E2=86=92_41.1?=
Date: Thu, 23 Sep 2021 11:29:25 +0000
Message-ID: <139144.patch.c8993cf9281a@nixpkgs.nixlore.dev>
In-Reply-To: <139144@nixpkgs.nixlore.dev>
References: <139144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139144/commits/c8993cf9281aaac3c9f20774f77d075d139bdfb0
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://ftp.gnome.org/pub/GNOME/sources/devhelp/41/devhelp-41.alpha.news
https://ftp.gnome.org/pub/GNOME/sources/devhelp/41/devhelp-41.beta.news
https://ftp.gnome.org/pub/GNOME/sources/devhelp/41/devhelp-41.rc.news
https://ftp.gnome.org/pub/GNOME/sources/devhelp/41/devhelp-41.0.news
https://ftp.gnome.org/pub/GNOME/sources/devhelp/41/devhelp-41.1.news

gnome.devhelp: 40.1 → 41.2
---
 .../gnome/devtools/devhelp/default.nix        | 24 ++++++++++++++-----
 1 file changed, 18 insertions(+), 6 deletions(-)

diff --git a/pkgs/desktops/gnome/devtools/devhelp/default.nix b/pkgs/desktops/gnome/devtools/devhelp/default.nix
index 6be6c77f7c27..2ad3c3ff39ad 100644
--- a/pkgs/desktops/gnome/devtools/devhelp/default.nix
+++ b/pkgs/desktops/gnome/devtools/devhelp/default.nix
@@ -7,10 +7,10 @@
 , gtk3
 , wrapGAppsHook
 , glib
-, amtk
 , appstream-glib
 , gobject-introspection
 , python3
+, gi-docgen
 , webkitgtk
 , gettext
 , itstool
@@ -20,11 +20,13 @@
 
 stdenv.mkDerivation rec {
   pname = "devhelp";
-  version = "40.1";
+  version = "41.2";
+
+  outputs = [ "out" "devdoc" ];
 
   src = fetchurl {
     url = "mirror://gnome/sources/devhelp/${lib.versions.major version}/${pname}-${version}.tar.xz";
-    sha256 = "PorZPoSEtEgjyuR0ov2dziLtbs0lZVWSzq17G2gya7s=";
+    sha256 = "7KqQsPTaqPsgMPbcaQv1M/+Zp3NDf+Dhis/oLZl/YNI=";
   };
 
   nativeBuildInputs = [
@@ -37,22 +39,27 @@ stdenv.mkDerivation rec {
     appstream-glib
     gobject-introspection
     python3
+    gi-docgen
   ];
 
   buildInputs = [
     glib
     gtk3
     webkitgtk
-    amtk
     gnome.adwaita-icon-theme
     gsettings-desktop-schemas
   ];
 
+  mesonFlags = [
+    "-Dgtk_doc=true"
+  ];
+
   doCheck = true;
 
   postPatch = ''
-    chmod +x meson_post_install.py # patchShebangs requires executable file
-    patchShebangs meson_post_install.py
+    # patchShebangs requires executable file
+    chmod +x build-aux/meson/meson_post_install.py
+    patchShebangs build-aux/meson/meson_post_install.py
   '';
 
   preFixup = ''
@@ -63,6 +70,11 @@ stdenv.mkDerivation rec {
     )
   '';
 
+  postFixup = ''
+    # Cannot be in postInstall, otherwise _multioutDocs hook in preFixup will move right back.
+    moveToOutput share/doc/devhelp-3 "$devdoc"
+  '';
+
   passthru = {
     updateScript = gnome.updateScript {
       packageName = "devhelp";
