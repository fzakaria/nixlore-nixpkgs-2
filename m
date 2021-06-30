From: "Finn Behrens" <me@kloenk.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] spice-gtk: darwin
Date: Wed, 30 Jun 2021 12:23:53 +0000
Message-ID: <128767.patch.57a385e5c21e@nixpkgs.nixlore.dev>
In-Reply-To: <128767@nixpkgs.nixlore.dev>
References: <128767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128767/commits/57a385e5c21e8bcef673382e0441a6746c2fce9c
X-GitHub-Login: kloenk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/spice-gtk/default.nix           | 22 ++++++++++++-------
 pkgs/top-level/all-packages.nix               |  1 -
 2 files changed, 14 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/libraries/spice-gtk/default.nix b/pkgs/development/libraries/spice-gtk/default.nix
index 3d76e67f67ad..1cb7011273f7 100644
--- a/pkgs/development/libraries/spice-gtk/default.nix
+++ b/pkgs/development/libraries/spice-gtk/default.nix
@@ -31,7 +31,7 @@
 , usbutils
 , vala
 , zlib
-, withPolkit ? true
+, withPolkit ? !stdenv.isDarwin
 }:
 
 # If this package is built with polkit support (withPolkit=true),
@@ -70,6 +70,9 @@ stdenv.mkDerivation rec {
     # get rid of absolute path to helper in store so we can use a setuid wrapper
     substituteInPlace src/usb-acl-helper.c \
       --replace 'ACL_HELPER_PATH"/' '"'
+
+    substituteInPlace subprojects/spice-common/meson.build \
+      --replace '-Werror' ""
   '';
 
   nativeBuildInputs = [
@@ -89,8 +92,8 @@ stdenv.mkDerivation rec {
   ];
 
   propagatedBuildInputs = [
-    gst_all_1.gst-plugins-base gst_all_1.gst-plugins-good
-  ];
+    gst_all_1.gst-plugins-base
+  ] ++ lib.optional stdenv.isLinux gst_all_1.gst-plugins-good;
 
   buildInputs = [
     cyrus_sasl
@@ -98,24 +101,27 @@ stdenv.mkDerivation rec {
     gtk3
     json-glib
     libcacard
-    libdrm
     libjpeg_turbo
     libopus
     libusb1
     lz4
     openssl
-    phodav
     pixman
     spice-protocol
-    usbredir
     zlib
-  ] ++ lib.optionals withPolkit [ polkit acl usbutils ] ;
+  ] ++ lib.optionals withPolkit [ polkit acl usbutils ]
+    ++ lib.optionals stdenv.isLinux [ libdrm phodav usbredir ];
 
   PKG_CONFIG_POLKIT_GOBJECT_1_POLICYDIR = "${placeholder "out"}/share/polkit-1/actions";
 
+
   mesonFlags = [
     "-Dcelt051=disabled"
     "-Dpulse=disabled" # is deprecated upstream
+    "-Dpolkit=${if withPolkit then "enabled" else "disabled"}"
+  ] ++ lib.optionals stdenv.isDarwin [
+    "-Dwebdav=disabled"
+    "-Dusbredir=disabled" 
   ];
 
   meta = with lib; {
@@ -130,6 +136,6 @@ stdenv.mkDerivation rec {
     homepage = "https://www.spice-space.org/";
     license = licenses.lgpl21;
     maintainers = [ maintainers.xeji ];
-    platforms = platforms.linux;
+    platforms = platforms.linux ++ platforms.darwin;
   };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 239444a13e07..891eb1bb32e8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -27473,7 +27473,6 @@ in
   virt-what = callPackage ../applications/virtualization/virt-what { };
 
   virt-manager = callPackage ../applications/virtualization/virt-manager {
-    spiceSupport = false;
     system-libvirt = libvirt;
   };
 
