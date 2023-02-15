From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] gather.nix
Date: Wed, 15 Feb 2023 15:21:53 +0000
Message-ID: <216488.patch.0e1f4a1d0d23@nixpkgs.nixlore.dev>
In-Reply-To: <216488@nixpkgs.nixlore.dev>
References: <216488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216488/commits/0e1f4a1d0d23875e0fb2af0707144c2f4a219e1e
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

TODO:

- [ ] wrapper derivation
- [ ] overrides.json that allows setting the platform stuff
- [ ] port lost pkg config entries to meta.pkgConfigModules
- [ ] test if pkg-config-data.json needs to be regenerated or not
- [ ] somehow warn that pkg-config-data.json is auto->enerated
- [ ] filter out aliases
- [ ] warn for unnecessary default-providers.json entries
---
 .../pkg-config/default-providers.json         | 787 ++++++++++++++++++
 pkgs/top-level/pkg-config/gather.nix          |  70 ++
 2 files changed, 857 insertions(+)
 create mode 100644 pkgs/top-level/pkg-config/default-providers.json
 create mode 100644 pkgs/top-level/pkg-config/gather.nix

diff --git a/pkgs/top-level/pkg-config/default-providers.json b/pkgs/top-level/pkg-config/default-providers.json
new file mode 100644
index 000000000000..f54bde709321
--- /dev/null
+++ b/pkgs/top-level/pkg-config/default-providers.json
@@ -0,0 +1,787 @@
+{
+  "IL": {
+    "attrPath": [
+      "libdevil"
+    ]
+  },
+  "ImageMagick": {
+    "attrPath": [
+      "imagemagick"
+    ]
+  },
+  "MagickWand": {
+    "attrPath": [
+      "imagemagick"
+    ]
+  },
+  "Qt5Concurrent": {
+    "attrPath": [
+      "qt5",
+      "qtbase"
+    ]
+  },
+  "Qt5Core": {
+    "attrPath": [
+      "qt5",
+      "qtbase"
+    ]
+  },
+  "Qt5DBus": {
+    "attrPath": [
+      "qt5",
+      "qtbase"
+    ]
+  },
+  "Qt5Gui": {
+    "attrPath": [
+      "qt5",
+      "qtbase"
+    ]
+  },
+  "Qt5Network": {
+    "attrPath": [
+      "qt5",
+      "qtbase"
+    ]
+  },
+  "Qt5OpenGL": {
+    "attrPath": [
+      "qt5",
+      "qtbase"
+    ]
+  },
+  "Qt5OpenGLExtensions": {
+    "attrPath": [
+      "qt5",
+      "qtbase"
+    ]
+  },
+  "Qt5PrintSupport": {
+    "attrPath": [
+      "qt5",
+      "qtbase"
+    ]
+  },
+  "Qt5Qml": {
+    "attrPath": [
+      "qt5",
+      "qtdeclarative"
+    ]
+  },
+  "Qt5QmlModels": {
+    "attrPath": [
+      "qt5",
+      "qtdeclarative"
+    ]
+  },
+  "Qt5Quick": {
+    "attrPath": [
+      "qt5",
+      "qtdeclarative"
+    ]
+  },
+  "Qt5QuickTest": {
+    "attrPath": [
+      "qt5",
+      "qtdeclarative"
+    ]
+  },
+  "Qt5QuickWidgets": {
+    "attrPath": [
+      "qt5",
+      "qtdeclarative"
+    ]
+  },
+  "Qt5Sql": {
+    "attrPath": [
+      "qt5",
+      "qtbase"
+    ]
+  },
+  "Qt5Test": {
+    "attrPath": [
+      "qt5",
+      "qtbase"
+    ]
+  },
+  "Qt5Widgets": {
+    "attrPath": [
+      "qt5",
+      "qtbase"
+    ]
+  },
+  "Qt5Xml": {
+    "attrPath": [
+      "qt5",
+      "qtbase"
+    ]
+  },
+  "SoapySDR": {
+    "attrPath": [
+      "soapysdr"
+    ]
+  },
+  "appindicator3-0.1": {
+    "attrPath": [
+      "libappindicator-gtk3"
+    ]
+  },
+  "dbusmenu-glib-0.4": {
+    "attrPath": [
+      "libdbusmenu"
+    ]
+  },
+  "dbusmenu-jsonloader-0.4": {
+    "attrPath": [
+      "libdbusmenu"
+    ]
+  },
+  "fftw3": {
+    "attrPath": [
+      "fftw"
+    ]
+  },
+  "fftw3f": {
+    "attrPath": [
+      "fftwFloat"
+    ]
+  },
+  "form": {
+    "attrPath": [
+      "ncurses"
+    ]
+  },
+  "formw": {
+    "attrPath": [
+      "ncurses"
+    ]
+  },
+  "gtk+-x11-3.0": {
+    "attrPath": [
+      "gtk3"
+    ]
+  },
+  "gdk-2.0": {
+    "attrPath": [
+      "gtk2"
+    ]
+  },
+  "gdk-3.0": {
+    "attrPath": [
+      "gtk3"
+    ]
+  },
+  "gdk-x11-2.0": {
+    "attrPath": [
+      "gtk2-x11"
+    ]
+  },
+  "gdk-x11-3.0": {
+    "attrPath": [
+      "gtk3-x11"
+    ]
+  },
+  "geos": {
+    "attrPath": [
+      "geos"
+    ]
+  },
+  "glew": {
+    "attrPath": [
+      "glew"
+    ]
+  },
+  "glu": {
+    "attrPath": [
+      "libGLU"
+    ]
+  },
+  "gnome-keyring-1": {
+    "attrPath": [
+      "libgnome-keyring"
+    ]
+  },
+  "gobject-introspection-1.0": {
+    "attrPath": [
+      "gobject-introspection"
+    ]
+  },
+  "gtk+-2.0": {
+    "attrPath": [
+      "gtk2"
+    ]
+  },
+  "gtk+-3.0": {
+    "attrPath": [
+      "gtk3"
+    ]
+  },
+  "gtk+-x11-2.0": {
+    "attrPath": [
+      "gtk2-x11"
+    ]
+  },
+  "gtksourceview-3.0": {
+    "attrPath": [
+      "gtksourceview3"
+    ]
+  },
+  "hidapi": {
+    "attrPath": [
+      "hidapi"
+    ]
+  },
+  "icu-i18n": {
+    "attrPath": [
+      "icu"
+    ]
+  },
+  "icu-io": {
+    "attrPath": [
+      "icu"
+    ]
+  },
+  "icu-uc": {
+    "attrPath": [
+      "icu"
+    ]
+  },
+  "imlib2": {
+    "attrPath": [
+      "imlib2"
+    ]
+  },
+  "jack": {
+    "attrPath": [
+      "libjack2"
+    ]
+  },
+  "javascriptcoregtk-4.0": {
+    "attrPath": [
+      "webkitgtk"
+    ]
+  },
+  "lapack": {
+    "attrPath": [
+      "liblapack"
+    ]
+  },
+  "libR": {
+    "attrPath": [
+      "R"
+    ]
+  },
+  "libavutil": {
+    "attrPath": [
+      "ffmpeg"
+    ]
+  },
+  "libcrypto": {
+    "attrPath": [
+      "openssl"
+    ]
+  },
+  "libcurl": {
+    "attrPath": [
+      "curl"
+    ]
+  },
+  "libecpg": {
+    "attrPath": [
+      "postgresql"
+    ]
+  },
+  "libecpg_compat": {
+    "attrPath": [
+      "postgresql"
+    ]
+  },
+  "libgsasl": {
+    "attrPath": [
+      "gsasl"
+    ]
+  },
+  "libidn": {
+    "attrPath": [
+      "libidn"
+    ]
+  },
+  "libjpeg": {
+    "attrPath": [
+      "libjpeg"
+    ]
+  },
+  "liblzma": {
+    "attrPath": [
+      "xz"
+    ]
+  },
+  "libmagic": {
+    "attrPath": [
+      "file"
+    ]
+  },
+  "libmnl": {
+    "attrPath": [
+      "libmnl"
+    ]
+  },
+  "libnotify": {
+    "attrPath": [
+      "libnotify"
+    ]
+  },
+  "libpcap": {
+    "attrPath": [
+      "libpcap"
+    ]
+  },
+  "libpcre": {
+    "attrPath": [
+      "pcre"
+    ]
+  },
+  "libpcre2-16": {
+    "attrPath": [
+      "pcre2"
+    ]
+  },
+  "libpcre2-32": {
+    "attrPath": [
+      "pcre2"
+    ]
+  },
+  "libpcre2-8": {
+    "attrPath": [
+      "pcre2"
+    ]
+  },
+  "libpcre2-posix": {
+    "attrPath": [
+      "pcre2"
+    ]
+  },
+  "libpgtypes": {
+    "attrPath": [
+      "postgresql"
+    ]
+  },
+  "libpng": {
+    "attrPath": [
+      "libpng"
+    ]
+  },
+  "libpq": {
+    "attrPath": [
+      "postgresql"
+    ]
+  },
+  "libpulse": {
+    "attrPath": [
+      "libpulseaudio"
+    ]
+  },
+  "libpulse-mainloop-glib": {
+    "attrPath": [
+      "libpulseaudio"
+    ]
+  },
+  "libpulse-simple": {
+    "attrPath": [
+      "libpulseaudio"
+    ]
+  },
+  "libqrencode": {
+    "attrPath": [
+      "qrencode"
+    ]
+  },
+  "librtlsdr": {
+    "attrPath": [
+      "rtl-sdr"
+    ]
+  },
+  "libsass": {
+    "attrPath": [
+      "libsass"
+    ]
+  },
+  "libsctp": {
+    "attrPath": [
+      "lksctp-tools"
+    ]
+  },
+  "libsecp256k1": {
+    "attrPath": [
+      "secp256k1"
+    ]
+  },
+  "libsodium": {
+    "attrPath": [
+      "libsodium"
+    ]
+  },
+  "libsoup-gnome-2.4": {
+    "attrPath": [
+      "libsoup"
+    ]
+  },
+  "libssh2": {
+    "attrPath": [
+      "libssh2"
+    ]
+  },
+  "libssl": {
+    "attrPath": [
+      "openssl"
+    ]
+  },
+  "libstatgrab": {
+    "attrPath": [
+      "libstatgrab"
+    ]
+  },
+  "libsystemd": {
+    "attrPath": [
+      "systemd"
+    ]
+  },
+  "libturbojpeg": {
+    "attrPath": [
+      "libjpeg"
+    ]
+  },
+  "libudev": {
+    "attrPath": [
+      "systemd"
+    ]
+  },
+  "libxml-2.0": {
+    "attrPath": [
+      "libxml2"
+    ]
+  },
+  "libzmq": {
+    "attrPath": [
+      "zeromq"
+    ]
+  },
+  "menu": {
+    "attrPath": [
+      "ncurses"
+    ]
+  },
+  "menuw": {
+    "attrPath": [
+      "ncurses"
+    ]
+  },
+  "ncurses": {
+    "attrPath": [
+      "ncurses"
+    ]
+  },
+  "ncurses++": {
+    "attrPath": [
+      "ncurses"
+    ]
+  },
+  "ncurses++w": {
+    "attrPath": [
+      "ncurses"
+    ]
+  },
+  "ncursesw": {
+    "attrPath": [
+      "ncurses"
+    ]
+  },
+  "netsnmp": {
+    "attrPath": [
+      "net_snmp"
+    ]
+  },
+  "nix-cmd": {
+    "attrPath": [
+      "nix"
+    ]
+  },
+  "nix-expr": {
+    "attrPath": [
+      "nix"
+    ]
+  },
+  "nix-main": {
+    "attrPath": [
+      "nix"
+    ]
+  },
+  "nix-store": {
+    "attrPath": [
+      "nix"
+    ]
+  },
+  "odbc": {
+    "attrPath": [
+      "unixODBC"
+    ]
+  },
+  "ompi": {
+    "attrPath": [
+      "openmpi"
+    ]
+  },
+  "ompi-c": {
+    "attrPath": [
+      "openmpi"
+    ]
+  },
+  "ompi-cxx": {
+    "attrPath": [
+      "openmpi"
+    ]
+  },
+  "ompi-f77": {
+    "attrPath": [
+      "openmpi"
+    ]
+  },
+  "ompi-f90": {
+    "attrPath": [
+      "openmpi"
+    ]
+  },
+  "ompi-fort": {
+    "attrPath": [
+      "openmpi"
+    ]
+  },
+  "openblas": {
+    "attrPath": [
+      "openblasCompat"
+    ]
+  },
+  "openssl": {
+    "attrPath": [
+      "openssl"
+    ]
+  },
+  "orte": {
+    "attrPath": [
+      "openmpi"
+    ]
+  },
+  "panel": {
+    "attrPath": [
+      "ncurses"
+    ]
+  },
+  "panelw": {
+    "attrPath": [
+      "ncurses"
+    ]
+  },
+  "pangocairo": {
+    "attrPath": [
+      "pango"
+    ]
+  },
+  "poppler-glib": {
+    "attrPath": [
+      "poppler_gi"
+    ]
+  },
+  "python": {
+    "attrPath": [
+      "python3"
+    ]
+  },
+  "ruby-2.7": {
+    "attrPath": [
+      "ruby_2_7"
+    ]
+  },
+  "ruby-3.0": {
+    "attrPath": [
+      "ruby_3_0"
+    ]
+  },
+  "ruby-3.1": {
+    "attrPath": [
+      "ruby_3_1"
+    ]
+  },
+  "sdl2": {
+    "attrPath": [
+      "SDL2"
+    ]
+  },
+  "sndfile": {
+    "attrPath": [
+      "libsndfile"
+    ]
+  },
+  "sqlite3": {
+    "attrPath": [
+      "sqlite"
+    ]
+  },
+  "taglib": {
+    "attrPath": [
+      "taglib"
+    ]
+  },
+  "taglib_c": {
+    "attrPath": [
+      "taglib"
+    ]
+  },
+  "tdjson": {
+    "attrPath": [
+      "tdlib"
+    ]
+  },
+  "tensorflow": {
+    "attrPath": [
+      "libtensorflow"
+    ]
+  },
+  "uuid": {
+    "attrPath": [
+      "libossp_uuid"
+    ]
+  },
+  "vte-2.91": {
+    "attrPath": [
+      "vte"
+    ]
+  },
+  "wayland-client": {
+    "attrPath": [
+      "wayland"
+    ]
+  },
+  "wayland-cursor": {
+    "attrPath": [
+      "wayland"
+    ]
+  },
+  "wayland-scanner": {
+    "attrPath": [
+      "wayland"
+    ]
+  },
+  "wayland-server": {
+    "attrPath": [
+      "wayland"
+    ]
+  },
+  "webkit2gtk-4.0": {
+    "attrPath": [
+      "webkitgtk"
+    ]
+  },
+  "webkit2gtk-web-extension-4.0": {
+    "attrPath": [
+      "webkitgtk"
+    ]
+  },
+  "x11": {
+    "attrPath": [
+      "xorg",
+      "libX11"
+    ]
+  },
+  "xau": {
+    "attrPath": [
+      "xorg",
+      "libXau"
+    ]
+  },
+  "xcursor": {
+    "attrPath": [
+      "xorg",
+      "libXcursor"
+    ]
+  },
+  "xerces-c": {
+    "attrPath": [
+      "xercesc"
+    ]
+  },
+  "xext": {
+    "attrPath": [
+      "xorg",
+      "libXext"
+    ]
+  },
+  "xft": {
+    "attrPath": [
+      "xorg",
+      "libXft"
+    ]
+  },
+  "xi": {
+    "attrPath": [
+      "xorg",
+      "libXi"
+    ]
+  },
+  "xinerama": {
+    "attrPath": [
+      "xorg",
+      "libXinerama"
+    ]
+  },
+  "xkbcommon": {
+    "attrPath": [
+      "libxkbcommon"
+    ]
+  },
+  "xpm": {
+    "attrPath": [
+      "xorg",
+      "libXpm"
+    ]
+  },
+  "xrandr": {
+    "attrPath": [
+      "xorg",
+      "libXrandr"
+    ]
+  },
+  "xrender": {
+    "attrPath": [
+      "xorg",
+      "libXrender"
+    ]
+  },
+  "xscrnsaver": {
+    "attrPath": [
+      "xorg",
+      "libXScrnSaver"
+    ]
+  },
+  "xtst": {
+    "attrPath": [
+      "xorg",
+      "libXtst"
+    ]
+  },
+  "xxf86vm": {
+    "attrPath": [
+      "xorg",
+      "libXxf86vm"
+    ]
+  },
+  "yaml-0.1": {
+    "attrPath": [
+      "libyaml"
+    ]
+  },
+  "zlib": {
+    "attrPath": [
+      "zlib"
+    ]
+  }
+}
diff --git a/pkgs/top-level/pkg-config/gather.nix b/pkgs/top-level/pkg-config/gather.nix
new file mode 100644
index 000000000000..c23a2a5e16da
--- /dev/null
+++ b/pkgs/top-level/pkg-config/gather.nix
@@ -0,0 +1,70 @@
+# SPDX-License-Identifier: MIT AND BSD-3-Clause
+#
+# Based on derivation-attr-paths.nix from distribution-nixpkgs
+# https://github.com/NixOS/cabal2nix/blob/5cd07f1df825084fd47cf49cf49f14569859a51c/distribution-nixpkgs/derivation-attr-paths.nix
+pkgs:
+
+let
+  inherit (pkgs) lib;
+
+  /* Condition for us to recurse: Either we are at the top-level or
+     recurseForDerivations is true.
+
+     Type :: list any -> any -> bool
+  */
+  recurseInto = path: x: path == [] ||
+    (lib.isAttrs x && (x.recurseForDerivations or false));
+
+  defaultProviders = lib.importJSON ./default-providers.json;
+
+  pickDefaultProvider = pkgConfigModule: alternatives:
+    let
+      count = builtins.length alternatives;
+      dataPath = toString ./default-providers.json;
+
+      default = defaultProviders.${pkgConfigModule} or null;
+    in
+    if count == 1 then
+      assert default == null || throw "yank ${pkgConfigModule}";
+      builtins.head alternatives
+    else
+      if default == null then
+        throw ''
+          Found ${toString count} providers for '${pkgConfigModule}', but no default
+          provider selection in '${dataPath}'. Alternatives are:
+
+          ${lib.concatMapStringsSep "\n" builtins.toJSON alternatives}
+        ''
+      else if !(builtins.elem default alternatives) then
+        throw "Default provider '${builtins.toJSON default}' for '${pkgConfigModule}' selected in '${dataPath}' not found in 'pkgs'"
+      else default;
+
+  pkgConfigModuleAttrPaths = pkgs:
+    let
+      go = attrPath: x:
+        let
+          inherit (builtins.tryEval x) value success;
+        in
+          if !success then [ ]
+          else if lib.isDerivation value && value ? meta.pkgConfigModules then
+            builtins.map
+              (pkgConfigModule: { ${pkgConfigModule} = { inherit attrPath; }; })
+              value.meta.pkgConfigModules
+          else if recurseInto attrPath x then
+            lib.concatLists (
+              lib.mapAttrsToList (n: go (attrPath ++ [ n ])) x
+            )
+          else [ ];
+    in
+      lib.zipAttrsWith
+        pickDefaultProvider
+        (go [ ] pkgs);
+in
+{
+  version = {
+    major = 0;
+    minor = 1;
+  };
+
+  modules = pkgConfigModuleAttrPaths pkgs;
+}
