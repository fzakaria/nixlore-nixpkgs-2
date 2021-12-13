From: "Daniel Poelzleithner" <poelzleithner@b1-systems.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] uhk-agent: init at 1.15.16
Date: Mon, 13 Dec 2021 22:38:07 +0000
Message-ID: <150603.patch.8d8d09813711@nixpkgs.nixlore.dev>
In-Reply-To: <150603@nixpkgs.nixlore.dev>
References: <150603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150603/commits/8d8d098137117c31514eeacfbcbb6c3d6e9b4778
X-GitHub-Login: poelzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/hardware/uhk.nix                | 11 +++++
 nixos/modules/module-list.nix                 |  1 +
 .../linux/uhk-udev-rules/50-uhk60.rules       |  6 +++
 .../linux/uhk-udev-rules/default.nix          | 24 +++++++++++
 pkgs/tools/misc/uhk-agent/default.nix         | 41 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 ++
 6 files changed, 87 insertions(+)
 create mode 100644 nixos/modules/hardware/uhk.nix
 create mode 100644 pkgs/os-specific/linux/uhk-udev-rules/50-uhk60.rules
 create mode 100644 pkgs/os-specific/linux/uhk-udev-rules/default.nix
 create mode 100644 pkgs/tools/misc/uhk-agent/default.nix

diff --git a/nixos/modules/hardware/uhk.nix b/nixos/modules/hardware/uhk.nix
new file mode 100644
index 000000000000..22c0b8ad0484
--- /dev/null
+++ b/nixos/modules/hardware/uhk.nix
@@ -0,0 +1,11 @@
+{ config, lib, pkgs, ... }:
+
+with lib; {
+  options.hardware.uhk.enable = mkEnableOption
+    "Enable support for UHK (Ultimate Hacking Keyboard) keyboards";
+
+  config = mkIf config.hardware.uhk.enable {
+    environment.systemPackages = [ pkgs.uhk-agent ];
+    services.udev.packages = [ pkgs.uhk-udev-rules ];
+  };
+}
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 1f826220a0f3..e6deb1afb396 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -81,6 +81,7 @@
   ./hardware/sata.nix
   ./hardware/wooting.nix
   ./hardware/uinput.nix
+  ./hardware/uhk.nix
   ./hardware/video/amdgpu-pro.nix
   ./hardware/video/capture/mwprocapture.nix
   ./hardware/video/bumblebee.nix
diff --git a/pkgs/os-specific/linux/uhk-udev-rules/50-uhk60.rules b/pkgs/os-specific/linux/uhk-udev-rules/50-uhk60.rules
new file mode 100644
index 000000000000..37afcbcb4e05
--- /dev/null
+++ b/pkgs/os-specific/linux/uhk-udev-rules/50-uhk60.rules
@@ -0,0 +1,6 @@
+# Ultimate Hacking Keyboard rules
+# These are the udev rules for accessing the USB interfaces of the UHK as non-root users.
+# Copy this file to /etc/udev/rules.d and physically reconnect the UHK afterwards.
+SUBSYSTEM=="input", ATTRS{idVendor}=="1d50", ATTRS{idProduct}=="612[0-7]", GROUP="input", MODE="0660"
+SUBSYSTEMS=="usb", ATTRS{idVendor}=="1d50", ATTRS{idProduct}=="612[0-7]", TAG+="uaccess"
+KERNEL=="hidraw*", ATTRS{idVendor}=="1d50", ATTRS{idProduct}=="612[0-7]", TAG+="uaccess"
diff --git a/pkgs/os-specific/linux/uhk-udev-rules/default.nix b/pkgs/os-specific/linux/uhk-udev-rules/default.nix
new file mode 100644
index 000000000000..edf8cd8d4587
--- /dev/null
+++ b/pkgs/os-specific/linux/uhk-udev-rules/default.nix
@@ -0,0 +1,24 @@
+{ lib, stdenv }:
+
+stdenv.mkDerivation rec {
+  pname = "uhk-udev-rules";
+  version = "20210525";
+
+  # Source: https://raw.githubusercontent.com/UltimateHackingKeyboard/agent/master/rules/50-uhk60.rules
+  src = [ ./50-uhk60.rules ];
+
+  dontUnpack = true;
+
+  installPhase = ''
+    install -Dpm644 $src $out/lib/udev/rules.d/50-uhk60.rules
+  '';
+
+  meta = with lib; {
+    homepage = "https://github.com/UltimateHackingKeyboard/agent";
+    description =
+      "udev rules that give users permission to program UHK keyboards";
+    platforms = platforms.linux;
+    license = "unknown";
+    maintainers = with maintainers; [ poelzi ];
+  };
+}
diff --git a/pkgs/tools/misc/uhk-agent/default.nix b/pkgs/tools/misc/uhk-agent/default.nix
new file mode 100644
index 000000000000..73c1782c52eb
--- /dev/null
+++ b/pkgs/tools/misc/uhk-agent/default.nix
@@ -0,0 +1,41 @@
+{ appimageTools, lib, fetchurl, makeWrapper, polkit, uhk-udev-rules }:
+
+let
+  pname = "uhk-agent";
+  version = "1.5.16";
+  name = "${pname}-${version}";
+
+  src = fetchurl {
+    url =
+      "https://github.com/UltimateHackingKeyboard/agent/releases/download/v${version}/UHK.Agent-${version}-linux-x86_64.AppImage";
+    name = "${name}.AppImage";
+    sha256 = "sha256-nJxfhmHt2bnu+lQOL7zQPzBe03n6yAVtyG7Y1atOpgg=";
+  };
+
+  appimageContents = appimageTools.extract {
+    name = "${pname}-${version}";
+    inherit src;
+  };
+in appimageTools.wrapType2 {
+  inherit src name;
+
+  extraPkgs = pkgs: with pkgs; [ polkit udev uhk-udev-rules ];
+
+  extraInstallCommands = ''
+    mv $out/bin/${name} $out/bin/${pname}
+
+    install -m 444 -D ${appimageContents}/${pname}.desktop -t $out/share/applications
+    substituteInPlace $out/share/applications/${pname}.desktop \
+      --replace 'Exec=AppRun' 'Exec=${pname}'
+    cp -r ${appimageContents}/usr/share/icons $out/share
+  '';
+
+  meta = with lib; {
+    description =
+      "Agent is the configuration application of the Ultimate Hacking Keyboard.";
+    homepage = "https://github.com/UltimateHackingKeyboard/agent";
+    license = licenses.mit;
+    maintainers = [ poelzi ];
+    platforms = [ "x86_64-linux" ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0940dc15be86..dec48c55a807 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1015,6 +1015,8 @@ with pkgs;
 
   topicctl = callPackage ../tools/misc/topicctl { };
 
+  uhk-agent = callPackage ../tools/misc/uhk-agent { };
+
   veikk-linux-driver-gui = libsForQt5.callPackage ../tools/misc/veikk-linux-driver-gui { };
 
   ventoy-bin = callPackage ../tools/cd-dvd/ventoy-bin { };
@@ -22932,6 +22934,8 @@ with pkgs;
 
   ugtrain = callPackage ../tools/misc/ugtrain { };
 
+  uhk-udev-rules = callPackage ../os-specific/linux/uhk-udev-rules { };
+
   untie = callPackage ../os-specific/linux/untie { };
 
   upower = callPackage ../os-specific/linux/upower { };
