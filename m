From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pidgin: bring back text-mode UI
Date: Sun, 01 Nov 2020 05:11:22 +0000
Message-ID: <102318.patch.1eb1fbe92625@nixpkgs.nixlore.dev>
In-Reply-To: <102318@nixpkgs.nixlore.dev>
References: <102318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102318/commits/1eb1fbe926253a8ffb19ffb188dc15fe23bf1ebb
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It disappeared in the parent commit.
---
 .../instant-messengers/pidgin/default.nix     |  8 ++--
 pkgs/development/libraries/libgnt/default.nix | 42 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 3 files changed, 48 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/development/libraries/libgnt/default.nix

diff --git a/pkgs/applications/networking/instant-messengers/pidgin/default.nix b/pkgs/applications/networking/instant-messengers/pidgin/default.nix
index 4ec8ee8d822f..7fc1ffccb87e 100644
--- a/pkgs/applications/networking/instant-messengers/pidgin/default.nix
+++ b/pkgs/applications/networking/instant-messengers/pidgin/default.nix
@@ -2,8 +2,9 @@
 , gtkspell2, aspell
 , gst_all_1, startupnotification, gettext
 , perlPackages, libxml2, nss, nspr, farstream
-, libXScrnSaver, ncurses, avahi, dbus, dbus-glib, intltool, libidn
+, libXScrnSaver, avahi, dbus, dbus-glib, intltool, libidn
 , lib, python, libICE, libXext, libSM
+, libgnt, ncurses
 , cyrus_sasl ? null
 , openssl ? null
 , gnutls ? null
@@ -23,8 +24,6 @@ let unwrapped = stdenv.mkDerivation rec {
     sha256 = "10070r8jp1m3cs8rjrn38rksi4h8yjj9pqncdbjdj5qian6y2cpi";
   };
 
-  inherit nss ncurses;
-
   nativeBuildInputs = [ makeWrapper ];
 
   NIX_CFLAGS_COMPILE = "-I${gst_all_1.gst-plugins-base.dev}/include/gstreamer-1.0";
@@ -33,9 +32,10 @@ let unwrapped = stdenv.mkDerivation rec {
     aspell startupnotification
     gst_all_1.gstreamer gst_all_1.gst-plugins-base gst_all_1.gst-plugins-good
     libxml2 nss nspr
-    libXScrnSaver ncurses python
+    libXScrnSaver python
     avahi dbus dbus-glib intltool libidn
     libICE libXext libSM cyrus_sasl
+    libgnt ncurses # optional: build finch - the console UI
   ]
   ++ (lib.optional (openssl != null) openssl)
   ++ (lib.optional (gnutls != null) gnutls)
diff --git a/pkgs/development/libraries/libgnt/default.nix b/pkgs/development/libraries/libgnt/default.nix
new file mode 100644
index 000000000000..d076ef60d80d
--- /dev/null
+++ b/pkgs/development/libraries/libgnt/default.nix
@@ -0,0 +1,42 @@
+{ stdenv, lib, fetchurl, meson, ninja, pkgconfig, python2
+, gtk-doc, docbook-xsl-nons
+, glib, ncurses, libxml2
+}:
+let
+  # Pidgin will get build-time dependency on gtk-doc anyway (through gstreamer).
+  docs = true;
+in
+stdenv.mkDerivation rec {
+  pname = "libgnt";
+  version = "2.14.0";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/pidgin/${pname}-${version}.tar.xz";
+    sha256 = "6b7ea2030c9755ad9756ab4b1d3396dccaef4a712eccce34d3990042bb4b3abf";
+  };
+
+  postPatch = ''
+    substituteInPlace meson.build --replace \
+      "ncurses_sys_prefix = '/usr'" \
+      "ncurses_sys_prefix = '${lib.getDev ncurses}'"
+  ''
+  + lib.optionalString (!docs) ''
+    sed "/^subdir('doc')$/d" -i meson.build
+  '';
+
+  outputs = [ "out" "dev" ] ++ lib.optional docs "devdoc";
+
+  nativeBuildInputs = [ meson ninja pkgconfig ]
+    ++ lib.optionals docs [ gtk-doc docbook-xsl-nons ];
+
+  # python2 is optional but Pidgin does depend on it (and python3 won't be accepted in 2.x)
+  buildInputs = [ glib ncurses libxml2 python2 ];
+
+  meta = with stdenv.lib; {
+    description = "An ncurses toolkit for creating text-mode graphical user interfaces";
+    homepage = "https://keep.imfreedom.org/libgnt/libgnt/";
+    license = licenses.gpl2Plus;
+    platforms = platforms.unix;
+  };
+}
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f3b4ebdcb940..9515d2b9f6e6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13638,6 +13638,8 @@ in
 
   libgksu = callPackage ../development/libraries/libgksu { };
 
+  libgnt = callPackage ../development/libraries/libgnt { };
+
   libgpgerror = callPackage ../development/libraries/libgpg-error { };
 
   # https://github.com/gpg/libgpg-error/blob/70058cd9f944d620764e57c838209afae8a58c78/README#L118-L140
