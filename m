From: "AndersonTorres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] treewide: update networking.networkmanager to services.networkmanager
Date: Thu, 08 Dec 2022 20:31:57 +0000
Message-ID: <205181.patch.8c69b0a163eb@nixpkgs.nixlore.dev>
In-Reply-To: <205181@nixpkgs.nixlore.dev>
References: <205181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205181/commits/8c69b0a163ebec0c2da20baaa60f8191cb60da65
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../installer/cd-dvd/installation-cd-graphical-base.nix    | 2 +-
 nixos/modules/installer/tools/tools.nix                    | 2 +-
 nixos/modules/programs/captive-browser.nix                 | 2 +-
 nixos/modules/services/hardware/tlp.nix                    | 2 +-
 nixos/modules/services/networking/connman.nix              | 4 ++--
 nixos/modules/services/networking/iwd.nix                  | 2 +-
 nixos/modules/services/networking/networkmanager.nix       | 6 +++---
 nixos/modules/services/networking/nftables.nix             | 2 +-
 nixos/modules/services/networking/twingate.nix             | 2 +-
 nixos/modules/services/networking/wpa_supplicant.nix       | 2 +-
 nixos/modules/services/x11/desktop-managers/cinnamon.nix   | 2 +-
 nixos/modules/services/x11/desktop-managers/gnome.nix      | 2 +-
 nixos/modules/services/x11/desktop-managers/pantheon.nix   | 2 +-
 nixos/modules/services/x11/desktop-managers/plasma5.nix    | 7 ++++---
 nixos/modules/services/x11/desktop-managers/xfce.nix       | 2 +-
 nixos/modules/system/boot/resolved.nix                     | 2 +-
 nixos/modules/virtualisation/azure-agent.nix               | 2 +-
 nixos/modules/virtualisation/nixos-containers.nix          | 2 +-
 nixos/modules/virtualisation/virtualbox-host.nix           | 2 +-
 nixos/tests/prometheus-exporters.nix                       | 2 +-
 20 files changed, 26 insertions(+), 25 deletions(-)

diff --git a/nixos/modules/installer/cd-dvd/installation-cd-graphical-base.nix b/nixos/modules/installer/cd-dvd/installation-cd-graphical-base.nix
index 4a00c52916f6..cb9383aa134c 100644
--- a/nixos/modules/installer/cd-dvd/installation-cd-graphical-base.nix
+++ b/nixos/modules/installer/cd-dvd/installation-cd-graphical-base.nix
@@ -25,7 +25,7 @@ with lib;
   services.xserver.enable = true;
 
   # Provide networkmanager for easy wireless configuration.
-  networking.networkmanager.enable = true;
+  services.networkmanager.enable = true;
   networking.wireless.enable = mkImageMediaOverride false;
 
   # KDE complains if power management is disabled (to be precise, if
diff --git a/nixos/modules/installer/tools/tools.nix b/nixos/modules/installer/tools/tools.nix
index e46a2df8fa6a..48e1e26a42e1 100644
--- a/nixos/modules/installer/tools/tools.nix
+++ b/nixos/modules/installer/tools/tools.nix
@@ -137,7 +137,7 @@ in
         # networking.hostName = "nixos"; # Define your hostname.
         # Pick only one of the below networking options.
         # networking.wireless.enable = true;  # Enables wireless support via wpa_supplicant.
-        # networking.networkmanager.enable = true;  # Easiest to use and most distros use this by default.
+        # services.networkmanager.enable = true;  # Easiest to use and most distros use this by default.
 
         # Set your time zone.
         # time.timeZone = "Europe/Amsterdam";
diff --git a/nixos/modules/programs/captive-browser.nix b/nixos/modules/programs/captive-browser.nix
index 36ceb1a69610..7ebafcb1e058 100644
--- a/nixos/modules/programs/captive-browser.nix
+++ b/nixos/modules/programs/captive-browser.nix
@@ -109,7 +109,7 @@ in
           optionalString cfg.bindInterface (escapeShellArgs (prefixes ++ [ cfg.interface ]));
       in
       mkOptionDefault (
-        if config.networking.networkmanager.enable then
+        if config.services.networkmanager.enable then
           "${pkgs.networkmanager}/bin/nmcli dev show ${iface []} | ${pkgs.gnugrep}/bin/fgrep IP4.DNS"
         else if config.networking.dhcpcd.enable then
           "${pkgs.dhcpcd}/bin/dhcpcd ${iface ["-U"]} | ${pkgs.gnugrep}/bin/fgrep domain_name_servers"
diff --git a/nixos/modules/services/hardware/tlp.nix b/nixos/modules/services/hardware/tlp.nix
index d2cc7c661c69..56874c612b9f 100644
--- a/nixos/modules/services/hardware/tlp.nix
+++ b/nixos/modules/services/hardware/tlp.nix
@@ -2,7 +2,7 @@
 with lib;
 let
   cfg = config.services.tlp;
-  enableRDW = config.networking.networkmanager.enable;
+  enableRDW = config.services.networkmanager.enable;
   tlp = pkgs.tlp.override { inherit enableRDW; };
   # TODO: Use this for having proper parameters in the future
   mkTlpConfig = tlpConfig: generators.toKeyValue {
diff --git a/nixos/modules/services/networking/connman.nix b/nixos/modules/services/networking/connman.nix
index 498991419579..96241b116a5f 100644
--- a/nixos/modules/services/networking/connman.nix
+++ b/nixos/modules/services/networking/connman.nix
@@ -98,8 +98,8 @@ in {
     }{
       # TODO: connman seemingly can be used along network manager and
       # connmanFull supports this - so this should be worked out somehow
-      assertion = !config.networking.networkmanager.enable;
-      message = "You can not use services.connman with networking.networkmanager";
+      assertion = !config.services.networkmanager.enable;
+      message = "You can not use services.connman with services.networkmanager";
     }];
 
     environment.systemPackages = [ cfg.package ];
diff --git a/nixos/modules/services/networking/iwd.nix b/nixos/modules/services/networking/iwd.nix
index 993a603c1ed5..faa3731b35c5 100644
--- a/nixos/modules/services/networking/iwd.nix
+++ b/nixos/modules/services/networking/iwd.nix
@@ -10,7 +10,7 @@ let
   defaults = {
     # without UseDefaultInterface, sometimes wlan0 simply goes AWOL with NetworkManager
     # https://iwd.wiki.kernel.org/interface_lifecycle#interface_management_in_iwd
-    General.UseDefaultInterface = with config.networking.networkmanager; (enable && (wifi.backend == "iwd"));
+    General.UseDefaultInterface = with config.services.networkmanager; (enable && (wifi.backend == "iwd"));
   };
   configFile = ini.generate "main.conf" (recursiveUpdate defaults cfg.settings);
 
diff --git a/nixos/modules/services/networking/networkmanager.nix b/nixos/modules/services/networking/networkmanager.nix
index d4b901c4cc32..7f426a7b0348 100644
--- a/nixos/modules/services/networking/networkmanager.nix
+++ b/nixos/modules/services/networking/networkmanager.nix
@@ -3,7 +3,7 @@
 with lib;
 
 let
-  cfg = config.networking.networkmanager;
+  cfg = config.services.networkmanager;
 
   delegateWireless = config.networking.wireless.enable == true && cfg.unmanaged != [];
 
@@ -364,7 +364,7 @@ in {
 
           If you enable this option the
           `networkmanager_strongswan` plugin will be added to
-          the {option}`networking.networkmanager.plugins` option
+          the {option}`services.networkmanager.plugins` option
           so you don't need to do that yourself.
         '';
       };
@@ -395,7 +395,7 @@ in {
     assertions = [
       { assertion = config.networking.wireless.enable == true -> cfg.unmanaged != [];
         message = ''
-          You can not use networking.networkmanager with networking.wireless.
+          You can not use services.networkmanager with networking.wireless.
           Except if you mark some interfaces as <literal>unmanaged</literal> by NetworkManager.
         '';
       }
diff --git a/nixos/modules/services/networking/nftables.nix b/nixos/modules/services/networking/nftables.nix
index bd13e8c9929a..a85783128d8e 100644
--- a/nixos/modules/services/networking/nftables.nix
+++ b/nixos/modules/services/networking/nftables.nix
@@ -97,7 +97,7 @@ in
   config = mkIf cfg.enable {
     boot.blacklistedKernelModules = [ "ip_tables" ];
     environment.systemPackages = [ pkgs.nftables ];
-    networking.networkmanager.firewallBackend = mkDefault "nftables";
+    services.networkmanager.firewallBackend = mkDefault "nftables";
     systemd.services.nftables = {
       description = "nftables firewall";
       before = [ "network-pre.target" ];
diff --git a/nixos/modules/services/networking/twingate.nix b/nixos/modules/services/networking/twingate.nix
index 17140bffd218..192301cc990e 100644
--- a/nixos/modules/services/networking/twingate.nix
+++ b/nixos/modules/services/networking/twingate.nix
@@ -14,7 +14,7 @@ in {
   config = mkIf cfg.enable {
 
     networking.firewall.checkReversePath = lib.mkDefault false;
-    networking.networkmanager.enable = true;
+    services.networkmanager.enable = true;
 
     environment.systemPackages = [ pkgs.twingate ]; # for the CLI
     systemd.packages = [ pkgs.twingate ];
diff --git a/nixos/modules/services/networking/wpa_supplicant.nix b/nixos/modules/services/networking/wpa_supplicant.nix
index 119575bdddb4..3fdce1950b5c 100644
--- a/nixos/modules/services/networking/wpa_supplicant.nix
+++ b/nixos/modules/services/networking/wpa_supplicant.nix
@@ -488,7 +488,7 @@ in {
       {
         assertion = length cfg.interfaces > 1 -> !cfg.dbusControlled;
         message =
-          let daemon = if config.networking.networkmanager.enable then "NetworkManager" else
+          let daemon = if config.services.networkmanager.enable then "NetworkManager" else
                        if config.services.connman.enable then "connman" else null;
               n = toString (length cfg.interfaces);
           in ''
diff --git a/nixos/modules/services/x11/desktop-managers/cinnamon.nix b/nixos/modules/services/x11/desktop-managers/cinnamon.nix
index 08c5625fc7dd..1e737f4e1dc7 100644
--- a/nixos/modules/services/x11/desktop-managers/cinnamon.nix
+++ b/nixos/modules/services/x11/desktop-managers/cinnamon.nix
@@ -116,7 +116,7 @@ in
       services.upower.enable = mkDefault config.powerManagement.enable;
       services.xserver.libinput.enable = mkDefault true;
       services.xserver.updateDbusEnvironment = true;
-      networking.networkmanager.enable = mkDefault true;
+      services.networkmanager.enable = mkDefault true;
 
       # Enable colord server
       services.colord.enable = true;
diff --git a/nixos/modules/services/x11/desktop-managers/gnome.nix b/nixos/modules/services/x11/desktop-managers/gnome.nix
index 9c1978e362bc..78eeeb51584e 100644
--- a/nixos/modules/services/x11/desktop-managers/gnome.nix
+++ b/nixos/modules/services/x11/desktop-managers/gnome.nix
@@ -359,7 +359,7 @@ in
         style = mkDefault "adwaita";
       };
 
-      networking.networkmanager.enable = mkDefault true;
+      services.networkmanager.enable = mkDefault true;
 
       services.xserver.updateDbusEnvironment = true;
 
diff --git a/nixos/modules/services/x11/desktop-managers/pantheon.nix b/nixos/modules/services/x11/desktop-managers/pantheon.nix
index 5c0203224e13..6c48d5149d60 100644
--- a/nixos/modules/services/x11/desktop-managers/pantheon.nix
+++ b/nixos/modules/services/x11/desktop-managers/pantheon.nix
@@ -174,7 +174,7 @@ in
         pkgs.pantheon.gnome-settings-daemon
       ];
       programs.dconf.enable = true;
-      networking.networkmanager.enable = mkDefault true;
+      services.networkmanager.enable = mkDefault true;
 
       # Global environment
       environment.systemPackages = (with pkgs.pantheon; [
diff --git a/nixos/modules/services/x11/desktop-managers/plasma5.nix b/nixos/modules/services/x11/desktop-managers/plasma5.nix
index 9fcb408c287d..bf88649eb29b 100644
--- a/nixos/modules/services/x11/desktop-managers/plasma5.nix
+++ b/nixos/modules/services/x11/desktop-managers/plasma5.nix
@@ -375,7 +375,7 @@ in
 
         # Optional hardware support features
         ++ lib.optionals config.hardware.bluetooth.enable [ bluedevil bluez-qt pkgs.openobex pkgs.obexftp ]
-        ++ lib.optional config.networking.networkmanager.enable plasma-nm
+        ++ lib.optional config.services.networkmanager.enable plasma-nm
         ++ lib.optional config.hardware.pulseaudio.enable plasma-pa
         ++ lib.optional config.services.pipewire.pulse.enable plasma-pa
         ++ lib.optional config.powerManagement.enable powerdevil
@@ -535,7 +535,7 @@ in
       assertions = [
         {
           # The user interface breaks without NetworkManager
-          assertion = config.networking.networkmanager.enable;
+          assertion = config.services.networkmanager.enable;
           message = "Plasma Mobile requires NetworkManager.";
         }
         {
@@ -584,7 +584,8 @@ in
       # The following services are needed or the UI is broken.
       hardware.bluetooth.enable = true;
       hardware.pulseaudio.enable = true;
-      networking.networkmanager.enable = true;
+
+      services.networkmanager.enable = true;
       # Required for autorotate
       hardware.sensor.iio.enable = lib.mkDefault true;
 
diff --git a/nixos/modules/services/x11/desktop-managers/xfce.nix b/nixos/modules/services/x11/desktop-managers/xfce.nix
index eee1f63ebdcc..c4c61ae7c1cd 100644
--- a/nixos/modules/services/x11/desktop-managers/xfce.nix
+++ b/nixos/modules/services/x11/desktop-managers/xfce.nix
@@ -106,7 +106,7 @@ in
       xfce4-taskmanager
       xfce4-terminal
     ] # TODO: NetworkManager doesn't belong here
-      ++ optional config.networking.networkmanager.enable networkmanagerapplet
+      ++ optional config.services.networkmanager.enable networkmanagerapplet
       ++ optional config.powerManagement.enable xfce4-power-manager
       ++ optionals config.hardware.pulseaudio.enable [
         pavucontrol
diff --git a/nixos/modules/system/boot/resolved.nix b/nixos/modules/system/boot/resolved.nix
index 0ab2a875975d..44128dd3f2c2 100644
--- a/nixos/modules/system/boot/resolved.nix
+++ b/nixos/modules/system/boot/resolved.nix
@@ -143,7 +143,7 @@ in
     };
 
     # If networkmanager is enabled, ask it to interface with resolved.
-    networking.networkmanager.dns = "systemd-resolved";
+    services.networkmanager.dns = "systemd-resolved";
 
     networking.resolvconf.package = pkgs.systemd;
 
diff --git a/nixos/modules/virtualisation/azure-agent.nix b/nixos/modules/virtualisation/azure-agent.nix
index abe6455a1a69..b5ae809677a4 100644
--- a/nixos/modules/virtualisation/azure-agent.nix
+++ b/nixos/modules/virtualisation/azure-agent.nix
@@ -79,7 +79,7 @@ in
       assertion = pkgs.stdenv.hostPlatform.isx86;
       message = "Azure not currently supported on ${pkgs.stdenv.hostPlatform.system}";
     } {
-      assertion = config.networking.networkmanager.enable == false;
+      assertion = config.services.networkmanager.enable == false;
       message = "Windows Azure Linux Agent is not compatible with NetworkManager";
     } ];
 
diff --git a/nixos/modules/virtualisation/nixos-containers.nix b/nixos/modules/virtualisation/nixos-containers.nix
index e1e640c44742..41f3c05d7d8c 100644
--- a/nixos/modules/virtualisation/nixos-containers.nix
+++ b/nixos/modules/virtualisation/nixos-containers.nix
@@ -866,7 +866,7 @@ in
 
     networking.dhcpcd.denyInterfaces = [ "ve-*" "vb-*" ];
 
-    services.udev.extraRules = optionalString config.networking.networkmanager.enable ''
+    services.udev.extraRules = optionalString config.services.networkmanager.enable ''
       # Don't manage interfaces created by nixos-container.
       ENV{INTERFACE}=="v[eb]-*", ENV{NM_UNMANAGED}="1"
     '';
diff --git a/nixos/modules/virtualisation/virtualbox-host.nix b/nixos/modules/virtualisation/virtualbox-host.nix
index b1565a09682a..9214e54de353 100644
--- a/nixos/modules/virtualisation/virtualbox-host.nix
+++ b/nixos/modules/virtualisation/virtualbox-host.nix
@@ -158,7 +158,7 @@ in
     networking.interfaces.vboxnet0.ipv4.addresses = [{ address = "192.168.56.1"; prefixLength = 24; }];
     # Make sure NetworkManager won't assume this interface being up
     # means we have internet access.
-    networking.networkmanager.unmanaged = ["vboxnet0"];
+    services.networkmanager.unmanaged = ["vboxnet0"];
   }) (mkIf config.networking.useNetworkd {
     systemd.network.networks."40-vboxnet0".extraConfig = ''
       [Link]
diff --git a/nixos/tests/prometheus-exporters.nix b/nixos/tests/prometheus-exporters.nix
index 5f50a3f87d5d..4869d9f3dfe5 100644
--- a/nixos/tests/prometheus-exporters.nix
+++ b/nixos/tests/prometheus-exporters.nix
@@ -658,7 +658,7 @@ let
         # ModemManager is installed when NetworkManager is enabled. Ensure it is
         # started and is wanted by NM and the exporter to start everything up
         # in the right order.
-        networking.networkmanager.enable = true;
+        services.networkmanager.enable = true;
         systemd.services.ModemManager = {
           enable = true;
           wantedBy = [ "NetworkManager.service" "prometheus-modemmanager-exporter.service" ];
