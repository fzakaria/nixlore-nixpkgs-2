From: =?utf-8?q?Dominik_Xaver_H=C3=B6rl?= <hoe.dom@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tor-browser-bundle-mutable: init
Date: Fri, 13 Nov 2020 08:29:35 +0000
Message-ID: <103668.patch.b44c51a81369@nixpkgs.nixlore.dev>
In-Reply-To: <103668@nixpkgs.nixlore.dev>
References: <103668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103668/commits/b44c51a81369cf4b51edff9c2acf42160e7d5a96
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tor-browser-bundle-bin/default.nix        |   1 +
 .../tor-browser-bundle-bin/mutable.nix        | 124 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |   4 +
 3 files changed, 129 insertions(+)
 create mode 100644 pkgs/applications/networking/browsers/tor-browser-bundle-bin/mutable.nix

diff --git a/pkgs/applications/networking/browsers/tor-browser-bundle-bin/default.nix b/pkgs/applications/networking/browsers/tor-browser-bundle-bin/default.nix
index ff2501d47ce0..890d679bc023 100644
--- a/pkgs/applications/networking/browsers/tor-browser-bundle-bin/default.nix
+++ b/pkgs/applications/networking/browsers/tor-browser-bundle-bin/default.nix
@@ -410,5 +410,6 @@ stdenv.mkDerivation rec {
     # the compound is "libre" in a strict sense (some components place certain
     # restrictions on redistribution), it's free enough for our purposes.
     license = licenses.free;
+    passthru = { inherit src srcs version; };
   };
 }
diff --git a/pkgs/applications/networking/browsers/tor-browser-bundle-bin/mutable.nix b/pkgs/applications/networking/browsers/tor-browser-bundle-bin/mutable.nix
new file mode 100644
index 000000000000..1e24838e25f4
--- /dev/null
+++ b/pkgs/applications/networking/browsers/tor-browser-bundle-bin/mutable.nix
@@ -0,0 +1,124 @@
+{ lib
+, buildFHSUserEnv
+, fetchurl
+, writers
+, tor-browser-bundle-bin
+
+# For XDG_DATA_DIRS
+, gnome3 # .adwaita-icon-theme
+, shared-mime-info
+, glib
+, gsettings-desktop-schemas
+, gtk3
+
+# override the bootstrapping script, useful for debugging
+, runScript ? null
+
+, audioSupport ? mediaSupport
+, pulseaudioSupport ? false
+# Media support (implies audio support)
+, mediaSupport ? true
+
+# Hardening
+, graphene-hardened-malloc
+# crashes with intel driver
+, useHardenedMalloc ? false
+
+}:
+
+let
+  lang = "en-US";
+  inherit (tor-browser-bundle-bin.meta.passthru) src srcs version;
+
+  # Bootstrapping script
+  tor-browser-bootstrap = writers.writeBash "tor-browser-bootstrap" ''
+    set -o errexit -o pipefail
+
+    if ! [[ -v XDG_DATA_HOME || -v HOME ]]; then
+      echo "Could not determine tor-browser home!"
+      exit 1
+    fi
+
+    TBB_HOME=''${XDG_DATA_HOME:-"$HOME/.local/share"}/tor-browser-mutable
+
+    # Copy the runtime if not present
+    if ! [[ -f "$TBB_HOME/start-tor-browser" ]]; then
+      mkdir -p "$TBB_HOME"
+      tar xf "${src}" --strip-components=2 -C "$TBB_HOME"
+    fi
+
+    # Set up the environment
+    ${lib.optionalString useHardenedMalloc ''
+      export LD_PRELOAD="${graphene-hardened-malloc}/lib/libhardened_malloc.so"
+    ''}
+
+    XDG_DATA_DIRS=${lib.concatMapStringsSep ":" (x: "${x}/share") [
+      gnome3.adwaita-icon-theme
+      shared-mime-info
+    ]}
+
+    XDG_DATA_DIRS+=":"${lib.concatMapStringsSep ":" (x: "${x}/share/gsettings-schemas/${x.name}") [
+      glib
+      gsettings-desktop-schemas
+      gtk3
+    ]}
+
+    exec -- "$TBB_HOME/start-tor-browser"
+
+  '';
+
+in buildFHSUserEnv {
+  name = "tor-browser";
+  targetPkgs = (pkgs: with pkgs; [
+      # libxul run-time dependencies
+      zlib
+      udev
+      atk
+      cairo
+      dbus
+      dbus-glib
+      fontconfig
+      freetype
+      gdk-pixbuf
+      glib
+      gtk3
+      xorg.libxcb
+      xorg.libX11
+      xorg.libXext
+      xorg.libXrender
+      xorg.libXt
+      pango
+    ] ++ lib.optionals pulseaudioSupport [
+      libpulseaudio
+      apulse
+    ]
+    # Media support (implies audio support)
+    ++ lib.optionals mediaSupport [
+      ffmpeg_3
+    ]);
+
+  runScript = if runScript != null then runScript else tor-browser-bootstrap;
+
+  meta = {
+    description = "Tor Browser Bundle built by torproject.org (self updating version)";
+    longDescription = ''
+      Tor Browser Bundle is a bundle of the Tor daemon, Tor Browser (heavily patched version of
+      Firefox), several essential extensions for Tor Browser, and some tools that glue those
+      together with a convenient UI.
+
+      `tor-browser-bundle-mutable` package is a wrapper for the official version built by torproject.org.
+      It will install the tor-browser bundle in a local prefix on first run, and set up a FHS compatible environment,
+      which allows the browser to work on nix based systems.
+    '';
+    homepage = "https://www.torproject.org/";
+    changelog = "https://gitweb.torproject.org/builders/tor-browser-build.git/plain/projects/tor-browser/Bundle-Data/Docs/ChangeLog.txt?h=maint-${version}";
+    platforms = lib.attrNames srcs;
+    maintainers = with lib.maintainers; [ xaverdh ];
+    hydraPlatforms = [];
+    # MPL2.0+, GPL+, &c.  While it's not entirely clear whether
+    # the compound is "libre" in a strict sense (some components place certain
+    # restrictions on redistribution), it's free enough for our purposes.
+    license = lib.licenses.free;
+  };
+
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4c74f0718c68..98fcf1173d34 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7649,6 +7649,10 @@ in
 
   tor-browser-bundle-bin = callPackage ../applications/networking/browsers/tor-browser-bundle-bin { };
 
+  tor-browser-bundle-mutable = callPackage ../applications/networking/browsers/tor-browser-bundle-bin/mutable.nix {
+    buildFHSUserEnv = buildFHSUserEnvBubblewrap;
+  };
+
   touchegg = callPackage ../tools/inputmethods/touchegg { };
 
   torsocks = callPackage ../tools/security/tor/torsocks.nix { };
