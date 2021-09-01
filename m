From: "Andy Richardson" <andy.john.richardson@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] figma: init at 0.8.1
Date: Wed, 01 Sep 2021 14:01:46 +0000
Message-ID: <136387.patch.4df20486ff98@nixpkgs.nixlore.dev>
In-Reply-To: <136387@nixpkgs.nixlore.dev>
References: <136387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136387/commits/4df20486ff9878422d1d19c0e847ba4c20e6d752
X-GitHub-Login: andyrichardson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/figma/default.nix | 133 +++++++++++++++++++
 pkgs/top-level/all-packages.nix              |   2 +
 2 files changed, 135 insertions(+)
 create mode 100644 pkgs/applications/graphics/figma/default.nix

diff --git a/pkgs/applications/graphics/figma/default.nix b/pkgs/applications/graphics/figma/default.nix
new file mode 100644
index 000000000000..bce1ec570cbe
--- /dev/null
+++ b/pkgs/applications/graphics/figma/default.nix
@@ -0,0 +1,133 @@
+{ pkgs, lib
+# Specify any font packages to include
+# e.g. figma.override { fonts = [ noto-fonts fira-code ]; }
+, fonts ? [ ], ... }:
+
+with pkgs;
+let
+  version = "0.8.1";
+  # Figma executable.
+  # Currently won't run outside of FHS even with autopatching - needs help.
+  figma-exec = stdenv.mkDerivation rec {
+    inherit version;
+    pname = "figma-exec";
+    src = pkgs.fetchurl {
+      url =
+        "https://github.com/Figma-Linux/figma-linux/releases/download/v${version}/figma-linux_${version}_linux_amd64.zip";
+      sha256 = "sha256-LqcjFLQeEQx/3HFy0mPoIynFy704omYVxv42IsY7s8k=";
+    };
+    buildInputs = [ unzip ];
+    unpackPhase = ''
+      runHook preUnpack
+      mkdir output
+      unzip $src -d output
+      runHook postUnpack
+    '';
+    installPhase = ''
+      APPDIR=$out/etc/figma-linux
+      # Copy application to etc
+      mkdir -p $out/etc/figma-linux
+      cp -r output/. $APPDIR
+
+      # Add icons
+      for size in 24 36 48 64 72 96 128 192 256 384 512; do
+        mkdir -p "$out/share/icons/hicolor/''${size}x''${size}/apps"
+        cp -rf "$APPDIR/icons/''${size}x''${size}.png" "$out/share/icons/hicolor/''${size}x''${size}/apps/figma-linux.png"
+      done
+      mkdir -p "$out/share/icons/hicolor/scalable/apps"
+      cp -rf "$APPDIR/icons/scalable.svg" "$out/share/icons/hicolor/scalable/apps/figma-linux.svg"
+
+      # Copy fonts
+      mkdir -p $out/share/fonts
+      ${lib.concatMapStringsSep "\n"
+      (f: "cp -r ${f}/share/fonts/. $out/share/fonts/") fonts}
+
+      # Link binary
+      mkdir -p $out/bin
+      ln -s $out/etc/figma-linux/figma-linux $out/bin/figma
+
+      # Link desktop item
+      mkdir -p $out/share/applications
+      ln -s ${desktopItem}/share/applications/* $out/share/applications
+    '';
+    desktopItem = makeDesktopItem {
+      name = "Figma";
+      exec = "figma";
+      icon = "figma-linux";
+      desktopName = "Figma";
+      genericName = "Vector Graphics Designer";
+      comment = "Unofficial desktop application for linux";
+      type = "Application";
+      categories = "Graphics;";
+      mimeType = "application/figma;x-scheme-handler/figma;";
+      extraDesktopEntries = { StartupWMClass = "figma-linux"; };
+    };
+  };
+  figma-fhs = buildFHSUserEnv {
+    name = "figma-fhs";
+    targetPkgs = pkgs: [
+      figma-exec
+      alsaLib
+      at_spi2_atk
+      at_spi2_core
+      atk
+      avahi
+      brotli
+      cairo
+      cups
+      dbus
+      expat
+      freetype
+      pango
+      gcc
+      glib
+      glibc
+      gdk_pixbuf
+      gtk3
+      icu
+      libxkbcommon
+      mesa
+      ffmpeg
+      libdrm
+      libGL
+      nss_3_53
+      nspr
+      udev
+      xorg.libXdamage
+      xorg.libXext
+      xorg.libX11
+      xorg.libXau
+      xorg.libxcb
+      xorg.libXcomposite
+      xorg.libXdmcp
+      xorg.libXfixes
+      xorg.libXrender
+      xorg.libXrandr
+      xorg.libxshmfence
+      wayland
+    ];
+    runScript = "figma";
+  };
+
+in stdenv.mkDerivation {
+  inherit version;
+  name = "figma";
+  src = builtins.path { path = ./.; };
+  nativeBuildInputs = [ figma-fhs ];
+  installPhase = ''
+    # Add binary link
+    mkdir -p $out/bin
+    cp -r ${figma-fhs}/bin/figma-fhs $out/bin/figma
+
+    # Link icons + desktop items
+    mkdir -p $out/share
+    cp -r ${figma-exec}/share/. $out/share
+  '';
+  meta = with lib; {
+    description = "unofficial Electron-based Figma desktop app for Linux";
+    homepage = "https://github.com/Figma-Linux/figma-linux";
+    # While the container application is GPL-2.0,
+    # Figma itself (running in the application) is nonFree.
+    license = licenses.unfree;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d67c5102d94e..1048da7ff02d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -455,6 +455,8 @@ with pkgs;
 
   fetchMavenArtifact = callPackage ../build-support/fetchmavenartifact { };
 
+  figma = callPackage ../applications/graphics/figma {};
+
   find-cursor = callPackage ../tools/X11/find-cursor { };
 
   flare-floss = callPackage ../tools/security/flare-floss { };
