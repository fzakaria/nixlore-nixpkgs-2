From: "IceDBorn" <github.envenomed@dralias.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] waybar-hyprland: init at 0.9.14
Date: Wed, 02 Nov 2022 15:14:30 +0000
Message-ID: <199175.patch.ddd439738388@nixpkgs.nixlore.dev>
In-Reply-To: <199175@nixpkgs.nixlore.dev>
References: <199175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199175/commits/ddd4397383888af71ebf07991ca085c31ed4f557
X-GitHub-Login: IceDBorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |   1 +
 nixos/modules/programs/waybar-hyprland.nix    |  20 +++
 .../misc/waybar-hyprland/default.nix          | 116 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |   2 +
 4 files changed, 139 insertions(+)
 create mode 100644 nixos/modules/programs/waybar-hyprland.nix
 create mode 100644 pkgs/applications/misc/waybar-hyprland/default.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 1e9298a6571d..fb2a87c14068 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -232,6 +232,7 @@
   ./programs/vim.nix
   ./programs/wavemon.nix
   ./programs/waybar.nix
+  ./programs/waybar-hyprland.nix
   ./programs/weylus.nix
   ./programs/wireshark.nix
   ./programs/wshowkeys.nix
diff --git a/nixos/modules/programs/waybar-hyprland.nix b/nixos/modules/programs/waybar-hyprland.nix
new file mode 100644
index 000000000000..7e04c1500b5e
--- /dev/null
+++ b/nixos/modules/programs/waybar-hyprland.nix
@@ -0,0 +1,20 @@
+{ lib, pkgs, config, ... }:
+
+with lib;
+
+{
+  options.programs.waybar-hyprland = {
+    enable = mkEnableOption (lib.mdDoc "waybar");
+  };
+
+  config = mkIf config.programs.waybar-hyprland.enable {
+    systemd.user.services.waybar = {
+      description = "Waybar as systemd service";
+      wantedBy = [ "graphical-session.target" ];
+      partOf = [ "graphical-session.target" ];
+      script = "${pkgs.waybar-hyprland}/bin/waybar";
+    };
+  };
+
+  meta.maintainers = [ maintainers.icedborn ];
+}
diff --git a/pkgs/applications/misc/waybar-hyprland/default.nix b/pkgs/applications/misc/waybar-hyprland/default.nix
new file mode 100644
index 000000000000..b2f5a4a5f662
--- /dev/null
+++ b/pkgs/applications/misc/waybar-hyprland/default.nix
@@ -0,0 +1,116 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, meson
+, pkg-config
+, ninja
+, wrapGAppsHook
+, wayland
+, wlroots
+, gtkmm3
+, libsigcxx
+, jsoncpp
+, scdoc
+, spdlog
+, gtk-layer-shell
+, howard-hinnant-date
+, libinotify-kqueue
+, libxkbcommon
+, evdevSupport    ? true,  libevdev
+, inputSupport    ? true,  libinput
+, jackSupport     ? true,  libjack2
+, mpdSupport      ? true,  libmpdclient
+, nlSupport       ? true,  libnl
+, pulseSupport    ? true,  libpulseaudio
+, rfkillSupport   ? true
+, runTests        ? true,  catch2_3
+, sndioSupport    ? true,  sndio
+, swaySupport     ? true,  sway
+, traySupport     ? true,  libdbusmenu-gtk3
+, udevSupport     ? true,  udev
+, upowerSupport   ? true,  upower
+, withMediaPlayer ? false, glib, gobject-introspection, python3, playerctl
+}:
+
+stdenv.mkDerivation rec {
+  pname = "waybar-hyprland";
+  version = "0.9.14";
+
+  src = fetchFromGitHub {
+    owner = "Alexays";
+    repo = "Waybar";
+    rev = version;
+    sha256 = "1tnFBUB7/MjnrCkfKOR2SZ/GB5Ik115zsnwjkNMB05E=";
+  };
+
+  nativeBuildInputs = [
+    meson ninja pkg-config scdoc wrapGAppsHook
+  ] ++ lib.optional withMediaPlayer gobject-introspection;
+
+  propagatedBuildInputs = lib.optionals withMediaPlayer [
+    glib
+    playerctl
+    python3.pkgs.pygobject3
+  ];
+  strictDeps = false;
+
+  buildInputs = with lib;
+    [ wayland wlroots gtkmm3 libsigcxx jsoncpp spdlog gtk-layer-shell howard-hinnant-date libxkbcommon ]
+    ++ optional  (!stdenv.isLinux) libinotify-kqueue
+    ++ optional  evdevSupport  libevdev
+    ++ optional  inputSupport  libinput
+    ++ optional  jackSupport   libjack2
+    ++ optional  mpdSupport    libmpdclient
+    ++ optional  nlSupport     libnl
+    ++ optional  pulseSupport  libpulseaudio
+    ++ optional  sndioSupport  sndio
+    ++ optional  swaySupport   sway
+    ++ optional  traySupport   libdbusmenu-gtk3
+    ++ optional  udevSupport   udev
+    ++ optional  upowerSupport upower;
+
+  checkInputs = [ catch2_3 ];
+  doCheck = runTests;
+
+  mesonFlags = (lib.mapAttrsToList
+    (option: enable: "-D${option}=${if enable then "enabled" else "disabled"}")
+    {
+      dbusmenu-gtk = traySupport;
+      jack = jackSupport;
+      libinput = inputSupport;
+      libnl = nlSupport;
+      libudev = udevSupport;
+      mpd = mpdSupport;
+      pulseaudio = pulseSupport;
+      rfkill = rfkillSupport;
+      sndio = sndioSupport;
+      tests = runTests;
+      upower_glib = upowerSupport;
+    }
+  ) ++ [
+    "-Dsystemd=disabled"
+    "-Dgtk-layer-shell=enabled"
+    "-Dman-pages=enabled"
+    "-Dexperimental=true" # Enable experimental features needed by hyprland
+  ];
+
+  # Use hyprland's workspace manager
+  postPatch = ''
+      sed -i 's/zext_workspace_handle_v1_activate(workspace_handle_);/const std::string command = "hyprctl dispatch workspace " + name_;\n\tsystem(command.c_str());/g' src/modules/wlr/workspace_manager.cpp
+    '';
+
+  preFixup = lib.optionalString withMediaPlayer ''
+      cp $src/resources/custom_modules/mediaplayer.py $out/bin/waybar-mediaplayer.py
+
+      wrapProgram $out/bin/waybar-mediaplayer.py \
+        --prefix PYTHONPATH : "$PYTHONPATH:$out/${python3.sitePackages}"
+    '';
+
+  meta = with lib; {
+    description = "Highly customizable Wayland bar for Sway and Wlroots based compositors";
+    license = licenses.mit;
+    maintainers = with maintainers; [ icedborn ];
+    platforms = platforms.unix;
+    homepage = "https://github.com/alexays/waybar";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d69db99ae482..3dc9a06fc6fa 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -29270,6 +29270,8 @@ with pkgs;
 
   waybar = callPackage ../applications/misc/waybar {};
 
+  waybar-hyprland = callPackage ../applications/misc/waybar-hyprland {};
+
   wayshot = callPackage ../tools/misc/wayshot { };
 
   waylevel = callPackage ../tools/misc/waylevel { };
