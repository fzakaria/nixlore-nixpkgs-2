From: "leo60228" <leo@60228.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] microsoft-edge-beta: init at 91.0.864.27
Date: Thu, 20 May 2021 13:44:57 +0000
Message-ID: <123805.patch.b59cdb74404c@nixpkgs.nixlore.dev>
In-Reply-To: <123805@nixpkgs.nixlore.dev>
References: <123805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123805/commits/b59cdb74404cc609e9a2180b0a9e03b950276638
X-GitHub-Login: leo60228
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../browsers/microsoft-edge/default.nix       | 158 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |   2 +
 2 files changed, 160 insertions(+)
 create mode 100644 pkgs/applications/networking/browsers/microsoft-edge/default.nix

diff --git a/pkgs/applications/networking/browsers/microsoft-edge/default.nix b/pkgs/applications/networking/browsers/microsoft-edge/default.nix
new file mode 100644
index 000000000000..db1970a91caa
--- /dev/null
+++ b/pkgs/applications/networking/browsers/microsoft-edge/default.nix
@@ -0,0 +1,158 @@
+{ lib, stdenv, patchelf, makeWrapper, fetchurl
+
+# Linked dynamic libraries.
+, glib, fontconfig, freetype, pango, cairo, libX11, libXi, atk, gconf, nss, nspr
+, libXcursor, libXext, libXfixes, libXrender, libXScrnSaver, libXcomposite, libxcb
+, alsaLib, libXdamage, libXtst, libXrandr, libxshmfence, expat, cups
+, dbus, gtk3, gdk-pixbuf, gcc-unwrapped, at-spi2-atk, at-spi2-core
+, libkrb5, libdrm, mesa
+, libxkbcommon, wayland # ozone/wayland
+
+# Command line programs
+, coreutils
+
+# command line arguments which are always set e.g "--disable-gpu"
+, commandLineArgs ? ""
+
+# Will crash without.
+, systemd
+
+# Loaded at runtime.
+, libexif
+
+# Additional dependencies according to other distros.
+## Ubuntu
+, liberation_ttf, curl, util-linux, xdg-utils, wget
+## Arch Linux.
+, flac, harfbuzz, icu, libpng, libopus, snappy, speechd
+## Gentoo
+, bzip2, libcap
+
+# Which distribution channel to use.
+, channel ? "beta"
+
+# Necessary for USB audio devices.
+, pulseSupport ? true, libpulseaudio ? null
+
+, gsettings-desktop-schemas
+, gnome
+
+# For video acceleration via VA-API (--enable-features=VaapiVideoDecoder)
+, libvaSupport ? true, libva
+
+# For Vulkan support (--enable-features=Vulkan)
+, vulkanSupport ? true, vulkan-loader
+}:
+
+with lib;
+
+let
+  opusWithCustomModes = libopus.override {
+    withCustomModes = true;
+  };
+
+  version = "91.0.864.27";
+
+  deps = [
+    glib fontconfig freetype pango cairo libX11 libXi atk gconf nss nspr
+    libXcursor libXext libXfixes libXrender libXScrnSaver libXcomposite libxcb
+    alsaLib libXdamage libXtst libXrandr libxshmfence expat cups
+    dbus gdk-pixbuf gcc-unwrapped.lib
+    systemd
+    libexif
+    liberation_ttf curl util-linux xdg-utils wget
+    flac harfbuzz icu libpng opusWithCustomModes snappy speechd
+    bzip2 libcap at-spi2-atk at-spi2-core
+    libkrb5 libdrm mesa coreutils
+    libxkbcommon wayland
+  ] ++ optional pulseSupport libpulseaudio
+    ++ optional libvaSupport libva
+    ++ optional vulkanSupport vulkan-loader
+    ++ [ gtk3 ];
+
+  suffix = "-" + channel;
+
+in stdenv.mkDerivation {
+  inherit version;
+
+  name = "microsoft-edge${suffix}-${version}";
+
+  src = fetchurl {
+    url = "https://packages.microsoft.com/repos/edge/pool/main/m/microsoft-edge-beta/microsoft-edge-beta_91.0.864.27-1_amd64.deb";
+    sha256 = "0pdjyn5j1bb8jma2bqcyn2dm9i7swp4m33hwvlggdj418bd2405j";
+  };
+
+  nativeBuildInputs = [ patchelf makeWrapper ];
+  buildInputs = [
+    # needed for GSETTINGS_SCHEMAS_PATH
+    gsettings-desktop-schemas glib gtk3
+
+    # needed for XDG_ICON_DIRS
+    gnome.adwaita-icon-theme
+  ];
+
+  unpackPhase = ''
+    ar x $src
+    tar xf data.tar.xz
+  '';
+
+  rpath = makeLibraryPath deps + ":" + makeSearchPathOutput "lib" "lib64" deps;
+  binpath = makeBinPath deps;
+
+  installPhase = ''
+    case ${channel} in
+      beta) appname=msedge-beta      dist=beta     ;;
+      dev)  appname=msedge-dev       dist=dev      ;;
+    esac
+
+    exe=$out/bin/microsoft-edge-$dist
+
+    mkdir -p $out/bin $out/share
+
+    cp -a opt/* $out/share
+    cp -a usr/share/* $out/share
+
+    # To fix --use-gl=egl:
+    test -e $out/share/microsoft/$appname/libEGL.so
+    ln -s libEGL.so $out/share/microsoft/$appname/libEGL.so.1
+    test -e $out/share/microsoft/$appname/libGLESv2.so
+    ln -s libGLESv2.so $out/share/microsoft/$appname/libGLESv2.so.2
+
+    substituteInPlace $out/share/applications/microsoft-edge-$dist.desktop \
+      --replace /usr/bin/microsoft-edge-$dist $exe
+    substituteInPlace $out/share/gnome-control-center/default-apps/microsoft-edge-$dist.xml \
+      --replace /opt/microsoft/$appname/microsoft-edge-$dist $exe
+    substituteInPlace $out/share/menu/microsoft-edge-$dist.menu \
+      --replace /opt $out/share \
+      --replace $out/share/microsoft/$appname/microsoft-edge-$dist $exe
+
+    for icon_file in $out/share/microsoft/msedge*/product_logo_[0-9]*.png; do
+      num_and_suffix="''${icon_file##*logo_}"
+      icon_size="''${num_and_suffix%_*}"
+      logo_output_prefix="$out/share/icons/hicolor"
+      logo_output_path="$logo_output_prefix/''${icon_size}x''${icon_size}/apps"
+      mkdir -p "$logo_output_path"
+      mv "$icon_file" "$logo_output_path/microsoft-edge-$dist.png"
+    done
+
+    makeWrapper "$out/share/microsoft/$appname/microsoft-edge-$dist" "$exe" \
+      --prefix LD_LIBRARY_PATH : "$rpath" \
+      --prefix PATH            : "$binpath" \
+      --prefix XDG_DATA_DIRS   : "$XDG_ICON_DIRS:$GSETTINGS_SCHEMAS_PATH" \
+      --add-flags ${escapeShellArg commandLineArgs}
+
+    for elf in $out/share/microsoft/$appname/{msedge,msedge-sandbox,crashpad_handler,nacl_helper}; do
+      patchelf --set-rpath $rpath $elf
+      patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" $elf
+    done
+  '';
+
+  meta = {
+    description = "A freeware web browser developed by Google";
+    homepage = "https://www.microsoftedgeinsider.com";
+    license = licenses.unfree;
+    maintainers = with maintainers; [ leo60228 ];
+    platforms = [ "x86_64-linux" ];
+    mainProgram = "microsoft-edge-${channel}";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a332d6dbed54..957f27499432 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16846,6 +16846,8 @@ in
 
   microsoft_gsl = callPackage ../development/libraries/microsoft_gsl { };
 
+  microsoft-edge-beta = callPackage ../applications/networking/browsers/microsoft-edge { gconf = gnome2.GConf; };
+
   micronucleus = callPackage ../development/tools/misc/micronucleus { };
 
   micropython = callPackage ../development/interpreters/micropython { };
