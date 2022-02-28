From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_2/3]_libsecret:_0.20.4_=E2=86=92_0.20.5?=
Date: Mon, 28 Feb 2022 13:30:46 +0000
Message-ID: <162221.patch.d56a0b9d728a@nixpkgs.nixlore.dev>
In-Reply-To: <162221@nixpkgs.nixlore.dev>
References: <162221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162221/commits/d56a0b9d728ac92383a135760f8daa5bed1c9bdb
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/libsecret/-/compare/0.20.4...0.20.5
---
 .../libraries/libsecret/default.nix           | 30 ++++++++++---------
 1 file changed, 16 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/libraries/libsecret/default.nix b/pkgs/development/libraries/libsecret/default.nix
index 36db62182e4e..aec0b8f120fb 100644
--- a/pkgs/development/libraries/libsecret/default.nix
+++ b/pkgs/development/libraries/libsecret/default.nix
@@ -2,6 +2,8 @@
 , lib
 , fetchurl
 , glib
+, meson
+, ninja
 , pkg-config
 , gettext
 , libxslt
@@ -11,7 +13,7 @@
 , libgcrypt
 , gobject-introspection
 , vala
-, gtk-doc
+, gi-docgen
 , gnome
 , gjs
 , libintl
@@ -21,25 +23,27 @@
 
 stdenv.mkDerivation rec {
   pname = "libsecret";
-  version = "0.20.4";
+  version = "0.20.5";
 
   outputs = [ "out" "dev" "devdoc" ];
 
   src = fetchurl {
     url = "mirror://gnome/sources/${pname}/${lib.versions.majorMinor version}/${pname}-${version}.tar.xz";
-    sha256 = "0a4xnfmraxchd9cq5ai66j12jv2vrgjmaaxz25kl031jvda4qnij";
+    sha256 = "P7PONA/NfbVNh8iT5pv8Kx9uTUsnkGX/5m2snw/RK00=";
   };
 
   nativeBuildInputs = [
+    meson
+    ninja
     pkg-config
     gettext
-    libxslt
+    libxslt # for xsltproc for building man pages
     docbook-xsl-nons
     docbook_xml_dtd_42
     libintl
     gobject-introspection
     vala
-    gtk-doc
+    gi-docgen
     glib
   ];
 
@@ -60,19 +64,12 @@ stdenv.mkDerivation rec {
     gjs
   ];
 
-  configureFlags = [
-    "--with-libgcrypt-prefix=${libgcrypt.dev}"
-  ];
-
-  enableParallelBuilding = true;
-
   # needs to run after install because typelibs point to absolute paths
   doInstallCheck = false; # Failed to load shared library '/force/shared/libmock_service.so.0' referenced by the typelib
 
   postPatch = ''
     patchShebangs \
-      ./tool/test-*.sh \
-      build/tap-unittest
+      ./tool/test-*.sh
   '';
 
   installCheckPhase = ''
@@ -81,11 +78,16 @@ stdenv.mkDerivation rec {
     export NO_AT_BRIDGE=1
     xvfb-run -s '-screen 0 800x600x24' dbus-run-session \
       --config-file=${dbus.daemon}/share/dbus-1/session.conf \
-      make check
+      meson test --print-errorlogs
 
     runHook postInstallCheck
   '';
 
+  postFixup = ''
+    # Cannot be in postInstall, otherwise _multioutDocs hook in preFixup will move right back.
+    moveToOutput "share/doc" "$devdoc"
+  '';
+
   passthru = {
     updateScript = gnome.updateScript {
       packageName = pname;
