From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] defaultPkgConfigPackageDataJson: get pkg-config-data.json from drv
Date: Wed, 15 Feb 2023 15:21:57 +0000
Message-ID: <216488.patch.8c8bac41238c@nixpkgs.nixlore.dev>
In-Reply-To: <216488@nixpkgs.nixlore.dev>
References: <216488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216488/commits/8c8bac41238c6fc6f9500b91b4c968e8b354cdec
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix               |   2 +
 .../pkg-config/defaultPkgConfigPackages.nix   |   4 +-
 .../defaultPkgConfigPackagesDataJson.nix      |  72 +++
 .../pkg-config/extra-pkg-config-data.json     |  42 ++
 pkgs/top-level/pkg-config/gather.nix          |   8 +-
 .../top-level/pkg-config/pkg-config-data.json | 522 ++----------------
 .../test-defaultPkgConfigPackages.nix         |   8 +-
 7 files changed, 185 insertions(+), 473 deletions(-)
 create mode 100644 pkgs/top-level/pkg-config/defaultPkgConfigPackagesDataJson.nix
 create mode 100644 pkgs/top-level/pkg-config/extra-pkg-config-data.json

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 18f0d9614749..95d09b488ce8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -117,6 +117,8 @@ with pkgs;
     dontRecurseIntoAttrs (
       import ./pkg-config/defaultPkgConfigPackages.nix pkgs
     );
+  defaultPkgConfigPackagesDataJson =
+    import ./pkg-config/defaultPkgConfigPackagesDataJson.nix pkgs;
 
   ### Nixpkgs maintainer tools
 
diff --git a/pkgs/top-level/pkg-config/defaultPkgConfigPackages.nix b/pkgs/top-level/pkg-config/defaultPkgConfigPackages.nix
index b3cf3cdca2fc..6923ec4584d6 100644
--- a/pkgs/top-level/pkg-config/defaultPkgConfigPackages.nix
+++ b/pkgs/top-level/pkg-config/defaultPkgConfigPackages.nix
@@ -21,8 +21,8 @@ let
     importJSON
     ;
 
-  data = importJSON ./pkg-config-data.json;
-  inherit (data) modules;
+  cachedData = importJSON ./pkg-config-data.json;
+  inherit (cachedData) modules;
 
   platform = pkgs.stdenv.hostPlatform;
 
diff --git a/pkgs/top-level/pkg-config/defaultPkgConfigPackagesDataJson.nix b/pkgs/top-level/pkg-config/defaultPkgConfigPackagesDataJson.nix
new file mode 100644
index 000000000000..e48841c196eb
--- /dev/null
+++ b/pkgs/top-level/pkg-config/defaultPkgConfigPackagesDataJson.nix
@@ -0,0 +1,72 @@
+pkgs:
+
+let
+  inherit (pkgs)
+    lib
+    stdenv
+    runCommand
+    writeShellScript
+  ;
+
+  pkgConfigModuleProviders = import ./gather.nix pkgs;
+
+  extraPkgConfigData = lib.importJSON ./extra-pkg-config-data.json;
+in
+
+stdenv.mkDerivation (finalAttrs: {
+  name = "pkg-config-data.json";
+
+  meta = {
+    # Prevent Hydra from evaluating / building this derivation. Note that it
+    # still may be built and evaluated via ./test-defaultPkgConfigPackages.nix
+    # depending on jobset configuration.
+    hydraPlatforms = [ ];
+  };
+
+  passAsFile = [ "text" ];
+  text = builtins.toJSON {
+    version = {
+      major = 0;
+      minor = 1;
+    };
+
+    # XXX comment
+    modules = lib.recursiveUpdate extraPkgConfigData pkgConfigModuleProviders;
+  };
+
+  passthru = {
+    tests.cachedData =
+      runCommand "cached-pkg-config-data.json-up-to-date" {} ''
+        diff -u "${./pkg-config-data.json}" "${finalAttrs.finalPackage}"
+        touch "$out"
+      '';
+
+    updateCache = writeShellScript "update-pkg-config-data.json" ''
+      set -euo pipefail
+
+      export PATH="${lib.makeBinPath [ pkgs.git pkgs.nix pkgs.coreutils ]}"
+
+      TMPDIR="$(mktemp -d)"
+      cleanup() {
+        rm -rf "$TMPDIR"
+      }
+      trap cleanup EXIT;
+
+      cd "$(git rev-parse --show-toplevel)"
+
+      newData="$(nix-build -A defaultPkgConfigPackagesDataJson --out-link "$TMPDIR/data-json")"
+      cp "$newData" ./pkgs/top-level/pkg-config/pkg-config-data.json
+    '';
+  };
+
+  # Work is mostly eval
+  preferLocalBuild = true;
+
+  nativeBuildInputs = [
+    pkgs.buildPackages.jq
+  ];
+
+  buildCommand = ''
+    jq . "$textPath" > "$out"
+  '';
+})
diff --git a/pkgs/top-level/pkg-config/extra-pkg-config-data.json b/pkgs/top-level/pkg-config/extra-pkg-config-data.json
new file mode 100644
index 000000000000..ea1f0346192a
--- /dev/null
+++ b/pkgs/top-level/pkg-config/extra-pkg-config-data.json
@@ -0,0 +1,42 @@
+{
+  "egl": {
+    "supportedWhenPlatformAttrsEqual": {
+      "isDarwin": false
+    }
+  },
+  "hidapi": {
+    "supportedWhenPlatformAttrsEqual": {
+      "isDarwin": true
+    }
+  },
+  "hidapi-hidraw": {
+    "supportedWhenPlatformAttrsEqual": {
+      "isDarwin": false
+    }
+  },
+  "hidapi-libusb": {
+    "supportedWhenPlatformAttrsEqual": {
+      "isDarwin": false
+    }
+  },
+  "libpulse-mainloop-glib": {
+    "supportedWhenPlatformAttrsEqual": {
+      "isDarwin": false
+    }
+  },
+  "wayland-client": {
+    "supportedWhenPlatformAttrsEqual": {
+      "isDarwin": false
+    }
+  },
+  "wayland-cursor": {
+    "supportedWhenPlatformAttrsEqual": {
+      "isDarwin": false
+    }
+  },
+  "wayland-server": {
+    "supportedWhenPlatformAttrsEqual": {
+      "isDarwin": false
+    }
+  }
+}
diff --git a/pkgs/top-level/pkg-config/gather.nix b/pkgs/top-level/pkg-config/gather.nix
index a03de1893d5e..e11d83f46c05 100644
--- a/pkgs/top-level/pkg-config/gather.nix
+++ b/pkgs/top-level/pkg-config/gather.nix
@@ -64,11 +64,5 @@ let
         pickDefaultProvider
         (go [ ] pkgs);
 in
-{
-  version = {
-    major = 0;
-    minor = 1;
-  };
 
-  modules = pkgConfigModuleAttrPaths pkgs;
-}
+pkgConfigModuleAttrPaths pkgs
diff --git a/pkgs/top-level/pkg-config/pkg-config-data.json b/pkgs/top-level/pkg-config/pkg-config-data.json
index 758986390b22..1775592aaf36 100644
--- a/pkgs/top-level/pkg-config/pkg-config-data.json
+++ b/pkgs/top-level/pkg-config/pkg-config-data.json
@@ -1,8 +1,4 @@
 {
-  "version": {
-    "major": 0,
-    "minor": 1
-  },
   "modules": {
     "IL": {
       "attrPath": [
@@ -67,36 +63,6 @@
         "qtbase"
       ]
     },
-    "Qt5Qml": {
-      "attrPath": [
-        "qt5",
-        "qtdeclarative"
-      ]
-    },
-    "Qt5QmlModels": {
-      "attrPath": [
-        "qt5",
-        "qtdeclarative"
-      ]
-    },
-    "Qt5Quick": {
-      "attrPath": [
-        "qt5",
-        "qtdeclarative"
-      ]
-    },
-    "Qt5QuickTest": {
-      "attrPath": [
-        "qt5",
-        "qtdeclarative"
-      ]
-    },
-    "Qt5QuickWidgets": {
-      "attrPath": [
-        "qt5",
-        "qtdeclarative"
-      ]
-    },
     "Qt5Sql": {
       "attrPath": [
         "qt5",
@@ -146,11 +112,21 @@
         "libappindicator-gtk3"
       ]
     },
+    "bz2": {
+      "attrPath": [
+        "bzip2_1_1"
+      ]
+    },
     "bzip2": {
       "attrPath": [
         "bzip2"
       ]
     },
+    "bzip3": {
+      "attrPath": [
+        "bzip3"
+      ]
+    },
     "cairo-gobject": {
       "attrPath": [
         "cairo"
@@ -181,6 +157,11 @@
         "libdbusmenu-gtk3"
       ]
     },
+    "dbusmenu-jsonloader-0.4": {
+      "attrPath": [
+        "libdbusmenu"
+      ]
+    },
     "egl": {
       "attrPath": [
         "libGL"
@@ -199,6 +180,16 @@
         "fftwFloat"
       ]
     },
+    "fftw3l": {
+      "attrPath": [
+        "fftwLongDouble"
+      ]
+    },
+    "fftw3q": {
+      "attrPath": [
+        "fftwQuad"
+      ]
+    },
     "form": {
       "attrPath": [
         "ncurses"
@@ -259,6 +250,16 @@
         "libGL"
       ]
     },
+    "glesv1_cm": {
+      "attrPath": [
+        "libGL"
+      ]
+    },
+    "glesv2": {
+      "attrPath": [
+        "libGL"
+      ]
+    },
     "glew": {
       "attrPath": [
         "glew"
@@ -351,15 +352,33 @@
         "gtk2-x11"
       ]
     },
+    "gtk+-x11-3.0": {
+      "attrPath": [
+        "gtk3"
+      ]
+    },
+    "gtksourceview-2.0": {
+      "attrPath": [
+        "gnome2",
+        "gtksourceview"
+      ]
+    },
     "gtksourceview-3.0": {
       "attrPath": [
         "gtksourceview3"
       ]
     },
-    "hidapi": {
+    "gtksourceview-4": {
       "attrPath": [
-        "hidapi"
-      ],
+        "gtksourceview4"
+      ]
+    },
+    "gtksourceview-5": {
+      "attrPath": [
+        "gtksourceview5"
+      ]
+    },
+    "hidapi": {
       "supportedWhenPlatformAttrsEqual": {
         "isDarwin": true
       }
@@ -450,194 +469,21 @@
         "curl"
       ]
     },
-    "libecpg": {
-      "attrPath": [
-        "postgresql"
-      ]
-    },
-    "libecpg_compat": {
-      "attrPath": [
-        "postgresql"
-      ]
-    },
-    "libgsasl": {
-      "attrPath": [
-        "gsasl"
-      ]
-    },
-    "libidn": {
-      "attrPath": [
-        "libidn"
-      ]
-    },
-    "libjpeg": {
-      "attrPath": [
-        "libjpeg"
-      ]
-    },
-    "liblzma": {
-      "attrPath": [
-        "xz"
-      ]
-    },
-    "libmagic": {
-      "attrPath": [
-        "file"
-      ]
-    },
-    "libmnl": {
-      "attrPath": [
-        "libmnl"
-      ]
-    },
-    "libnotify": {
-      "attrPath": [
-        "libnotify"
-      ]
-    },
-    "libpcap": {
-      "attrPath": [
-        "libpcap"
-      ]
-    },
-    "libpcre": {
-      "attrPath": [
-        "pcre"
-      ]
-    },
-    "libpcre2-16": {
-      "attrPath": [
-        "pcre2"
-      ]
-    },
-    "libpcre2-32": {
-      "attrPath": [
-        "pcre2"
-      ]
-    },
-    "libpcre2-8": {
-      "attrPath": [
-        "pcre2"
-      ]
-    },
-    "libpcre2-posix": {
-      "attrPath": [
-        "pcre2"
-      ]
-    },
-    "libpgtypes": {
-      "attrPath": [
-        "postgresql"
-      ]
-    },
-    "libpng": {
-      "attrPath": [
-        "libpng"
-      ]
-    },
-    "libpq": {
-      "attrPath": [
-        "postgresql"
-      ]
-    },
-    "libpulse": {
-      "attrPath": [
-        "libpulseaudio"
-      ]
-    },
     "libpulse-mainloop-glib": {
-      "attrPath": [
-        "libpulseaudio"
-      ],
       "supportedWhenPlatformAttrsEqual": {
         "isDarwin": false
       }
     },
-    "libpulse-simple": {
-      "attrPath": [
-        "libpulseaudio"
-      ]
-    },
-    "libqrencode": {
-      "attrPath": [
-        "qrencode"
-      ]
-    },
-    "librtlsdr": {
-      "attrPath": [
-        "rtl-sdr"
-      ]
-    },
-    "libsass": {
-      "attrPath": [
-        "libsass"
-      ]
-    },
-    "libsctp": {
-      "attrPath": [
-        "lksctp-tools"
-      ]
-    },
-    "libsecp256k1": {
-      "attrPath": [
-        "secp256k1"
-      ]
-    },
-    "libsodium": {
-      "attrPath": [
-        "libsodium"
-      ]
-    },
-    "libsoup-gnome-2.4": {
-      "attrPath": [
-        "libsoup"
-      ]
-    },
-    "libssh2": {
-      "attrPath": [
-        "libssh2"
-      ]
-    },
     "libssl": {
       "attrPath": [
         "openssl"
       ]
     },
-    "libstatgrab": {
-      "attrPath": [
-        "libstatgrab"
-      ]
-    },
-    "libsystemd": {
-      "attrPath": [
-        "systemd"
-      ]
-    },
-    "libturbojpeg": {
-      "attrPath": [
-        "libjpeg"
-      ]
-    },
-    "libudev": {
-      "attrPath": [
-        "systemd"
-      ]
-    },
-    "libxml-2.0": {
-      "attrPath": [
-        "libxml2"
-      ]
-    },
     "libzip": {
       "attrPath": [
         "libzip"
       ]
     },
-    "libzmq": {
-      "attrPath": [
-        "zeromq"
-      ]
-    },
     "menu": {
       "attrPath": [
         "ncurses"
@@ -668,81 +514,11 @@
         "ncurses"
       ]
     },
-    "netsnmp": {
-      "attrPath": [
-        "net_snmp"
-      ]
-    },
-    "nix-cmd": {
-      "attrPath": [
-        "nix"
-      ]
-    },
-    "nix-expr": {
-      "attrPath": [
-        "nix"
-      ]
-    },
-    "nix-main": {
-      "attrPath": [
-        "nix"
-      ]
-    },
-    "nix-store": {
-      "attrPath": [
-        "nix"
-      ]
-    },
-    "odbc": {
-      "attrPath": [
-        "unixODBC"
-      ]
-    },
-    "ompi": {
-      "attrPath": [
-        "openmpi"
-      ]
-    },
-    "ompi-c": {
-      "attrPath": [
-        "openmpi"
-      ]
-    },
-    "ompi-cxx": {
-      "attrPath": [
-        "openmpi"
-      ]
-    },
-    "ompi-f77": {
-      "attrPath": [
-        "openmpi"
-      ]
-    },
-    "ompi-f90": {
-      "attrPath": [
-        "openmpi"
-      ]
-    },
-    "ompi-fort": {
-      "attrPath": [
-        "openmpi"
-      ]
-    },
-    "openblas": {
-      "attrPath": [
-        "openblasCompat"
-      ]
-    },
     "openssl": {
       "attrPath": [
         "openssl"
       ]
     },
-    "orte": {
-      "attrPath": [
-        "openmpi"
-      ]
-    },
     "panel": {
       "attrPath": [
         "ncurses"
@@ -753,106 +529,17 @@
         "ncurses"
       ]
     },
-    "pangocairo": {
-      "attrPath": [
-        "pango"
-      ]
-    },
-    "poppler-glib": {
-      "attrPath": [
-        "poppler_gi"
-      ]
-    },
-    "python": {
-      "attrPath": [
-        "python3"
-      ]
-    },
-    "ruby-2.7": {
-      "attrPath": [
-        "ruby_2_7"
-      ]
-    },
-    "ruby-3.0": {
-      "attrPath": [
-        "ruby_3_0"
-      ]
-    },
-    "ruby-3.1": {
-      "attrPath": [
-        "ruby_3_1"
-      ]
-    },
-    "sdl2": {
-      "attrPath": [
-        "SDL2"
-      ]
-    },
-    "sndfile": {
-      "attrPath": [
-        "libsndfile"
-      ]
-    },
-    "sqlite3": {
-      "attrPath": [
-        "sqlite"
-      ]
-    },
-    "taglib": {
-      "attrPath": [
-        "taglib"
-      ]
-    },
-    "taglib_c": {
-      "attrPath": [
-        "taglib"
-      ]
-    },
-    "tdjson": {
-      "attrPath": [
-        "tdlib"
-      ]
-    },
-    "tensorflow": {
-      "attrPath": [
-        "libtensorflow"
-      ]
-    },
-    "uuid": {
-      "attrPath": [
-        "libossp_uuid"
-      ]
-    },
-    "vte-2.91": {
-      "attrPath": [
-        "vte"
-      ]
-    },
     "wayland-client": {
-      "attrPath": [
-        "wayland"
-      ],
       "supportedWhenPlatformAttrsEqual": {
         "isDarwin": false
       }
     },
     "wayland-cursor": {
-      "attrPath": [
-        "wayland"
-      ],
       "supportedWhenPlatformAttrsEqual": {
         "isDarwin": false
       }
     },
-    "wayland-scanner": {
-      "attrPath": [
-        "wayland"
-      ]
-    },
     "wayland-server": {
-      "attrPath": [
-        "wayland"
-      ],
       "supportedWhenPlatformAttrsEqual": {
         "isDarwin": false
       }
@@ -867,103 +554,14 @@
         "webkitgtk"
       ]
     },
-    "x11": {
-      "attrPath": [
-        "xorg",
-        "libX11"
-      ]
-    },
-    "xau": {
-      "attrPath": [
-        "xorg",
-        "libXau"
-      ]
-    },
-    "xcursor": {
-      "attrPath": [
-        "xorg",
-        "libXcursor"
-      ]
-    },
-    "xerces-c": {
-      "attrPath": [
-        "xercesc"
-      ]
-    },
-    "xext": {
-      "attrPath": [
-        "xorg",
-        "libXext"
-      ]
-    },
-    "xft": {
-      "attrPath": [
-        "xorg",
-        "libXft"
-      ]
-    },
-    "xi": {
-      "attrPath": [
-        "xorg",
-        "libXi"
-      ]
-    },
-    "xinerama": {
-      "attrPath": [
-        "xorg",
-        "libXinerama"
-      ]
-    },
-    "xkbcommon": {
-      "attrPath": [
-        "libxkbcommon"
-      ]
-    },
-    "xpm": {
-      "attrPath": [
-        "xorg",
-        "libXpm"
-      ]
-    },
-    "xrandr": {
-      "attrPath": [
-        "xorg",
-        "libXrandr"
-      ]
-    },
-    "xrender": {
-      "attrPath": [
-        "xorg",
-        "libXrender"
-      ]
-    },
-    "xscrnsaver": {
-      "attrPath": [
-        "xorg",
-        "libXScrnSaver"
-      ]
-    },
-    "xtst": {
-      "attrPath": [
-        "xorg",
-        "libXtst"
-      ]
-    },
-    "xxf86vm": {
-      "attrPath": [
-        "xorg",
-        "libXxf86vm"
-      ]
-    },
-    "yaml-0.1": {
-      "attrPath": [
-        "libyaml"
-      ]
-    },
     "zlib": {
       "attrPath": [
         "zlib"
       ]
     }
+  },
+  "version": {
+    "major": 0,
+    "minor": 1
   }
 }
diff --git a/pkgs/top-level/pkg-config/test-defaultPkgConfigPackages.nix b/pkgs/top-level/pkg-config/test-defaultPkgConfigPackages.nix
index 37687117987d..f645c7441e72 100644
--- a/pkgs/top-level/pkg-config/test-defaultPkgConfigPackages.nix
+++ b/pkgs/top-level/pkg-config/test-defaultPkgConfigPackages.nix
@@ -1,10 +1,14 @@
 # cd nixpkgs
 # nix-build -A tests.pkg-config.defaultPkgConfigPackages
-{ lib, pkg-config, defaultPkgConfigPackages, runCommand, testers }:
+{ lib, pkg-config, defaultPkgConfigPackages, defaultPkgConfigPackagesDataJson, runCommand, testers }:
 let
   inherit (lib.strings) escapeNixIdentifier;
 
-  allTests = lib.mapAttrs (k: v: if v == null then null else makePkgConfigTestMaybe k v) defaultPkgConfigPackages;
+  allTests =
+    lib.mapAttrs (k: v: if v == null then null else makePkgConfigTestMaybe k v) defaultPkgConfigPackages // {
+      # This will test if the data JSON file is still up to date
+      inherit (defaultPkgConfigPackagesDataJson.tests) cachedData;
+    };
 
   # nix-build rejects attribute names with periods
   # This will build those regardless.
