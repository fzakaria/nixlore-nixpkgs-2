From: "Mark Vainomaa" <mikroskeem@mikroskeem.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] spice-gtk: fix darwin build
Date: Mon, 27 Dec 2021 15:58:21 +0000
Message-ID: <152350.patch.806ceb4e3778@nixpkgs.nixlore.dev>
In-Reply-To: <152350@nixpkgs.nixlore.dev>
References: <152350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152350/commits/806ceb4e37785171b4a21e976b8c1a717d2a9d0b
X-GitHub-Login: mikroskeem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/libraries/spice-gtk/default.nix | 17 ++++++++++-------
 1 file changed, 10 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/libraries/spice-gtk/default.nix b/pkgs/development/libraries/spice-gtk/default.nix
index db5db61c6e99..8d914ed35bec 100644
--- a/pkgs/development/libraries/spice-gtk/default.nix
+++ b/pkgs/development/libraries/spice-gtk/default.nix
@@ -33,7 +33,7 @@
 , vala
 , wayland-protocols
 , zlib
-, withPolkit ? true
+, withPolkit ? (!stdenv.isDarwin)
 }:
 
 # If this package is built with polkit support (withPolkit=true),
@@ -78,6 +78,8 @@ stdenv.mkDerivation rec {
       "# meson.add_install_script('../build-aux/setcap-or-suid',"
   '';
 
+  NIX_CFLAGS_COMPILE = if stdenv.isDarwin then "-Wno-unused-function -Wno-missing-field-initializers" else null;
+
   nativeBuildInputs = [
     docbook_xsl
     gettext
@@ -104,20 +106,18 @@ stdenv.mkDerivation rec {
     gtk3
     json-glib
     libcacard
-    libcap_ng
-    libdrm
     libjpeg_turbo
     libopus
     libusb1
     lz4
     openssl
-    phodav
     pixman
     spice-protocol
     usbredir
-    wayland-protocols
     zlib
-  ] ++ lib.optionals withPolkit [ polkit acl ] ;
+  ]
+  ++ lib.optionals withPolkit [ polkit acl ]
+  ++ lib.optionals (!stdenv.isDarwin) [ libcap_ng libdrm phodav wayland-protocols ];
 
   PKG_CONFIG_POLKIT_GOBJECT_1_POLICYDIR = "${placeholder "out"}/share/polkit-1/actions";
 
@@ -126,6 +126,9 @@ stdenv.mkDerivation rec {
     "-Dusb-ids-path=${hwdata}/share/hwdata/usb.ids"
   ] ++ lib.optionals (!withPolkit) [
     "-Dpolkit=disabled"
+  ] ++ lib.optionals stdenv.isDarwin [
+    "-Dwebdav=disabled" # no phodav
+    "-Dlibcap-ng=disabled"
   ];
 
   meta = with lib; {
@@ -140,6 +143,6 @@ stdenv.mkDerivation rec {
     homepage = "https://www.spice-space.org/";
     license = licenses.lgpl21;
     maintainers = [ maintainers.xeji ];
-    platforms = platforms.linux;
+    platforms = platforms.unix;
   };
 }
