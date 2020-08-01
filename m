From: "Ben Wolsieffer" <benwolsieffer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/wpa_supplicant: add configFile option
Date: Sat, 01 Aug 2020 20:16:24 +0000
Message-ID: <94473.patch.6f5f3ceffed9@nixpkgs.nixlore.dev>
In-Reply-To: <94473@nixpkgs.nixlore.dev>
References: <94473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94473/commits/6f5f3ceffed9d45babc0e93e7fa3caac9711f720
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows a custom config file to be located somewhere other than
/etc/wpa_supplicant.conf
---
 .../services/networking/wpa_supplicant.nix    | 56 +++++++++++--------
 1 file changed, 33 insertions(+), 23 deletions(-)

diff --git a/nixos/modules/services/networking/wpa_supplicant.nix b/nixos/modules/services/networking/wpa_supplicant.nix
index 08a17d20ed7f..a4a8a13abe68 100644
--- a/nixos/modules/services/networking/wpa_supplicant.nix
+++ b/nixos/modules/services/networking/wpa_supplicant.nix
@@ -4,28 +4,6 @@ with lib;
 
 let
   cfg = config.networking.wireless;
-  configFile = if cfg.networks != {} || cfg.extraConfig != "" || cfg.userControlled.enable then pkgs.writeText "wpa_supplicant.conf" ''
-    ${optionalString cfg.userControlled.enable ''
-      ctrl_interface=DIR=/run/wpa_supplicant GROUP=${cfg.userControlled.group}
-      update_config=1''}
-    ${cfg.extraConfig}
-    ${concatStringsSep "\n" (mapAttrsToList (ssid: config: with config; let
-      key = if psk != null
-        then ''"${psk}"''
-        else pskRaw;
-      baseAuth = if key != null
-        then ''psk=${key}''
-        else ''key_mgmt=NONE'';
-    in ''
-      network={
-        ssid="${ssid}"
-        ${optionalString (priority != null) ''priority=${toString priority}''}
-        ${optionalString hidden "scan_ssid=1"}
-        ${if (auth != null) then auth else baseAuth}
-        ${extraConfig}
-      }
-    '') cfg.networks)}
-  '' else "/etc/wpa_supplicant.conf";
 in {
   options = {
     networking.wireless = {
@@ -202,6 +180,15 @@ in {
           for available options.
         '';
       };
+
+      configFile = mkOption {
+        type = types.path;
+        default = "/etc/wpa_supplicant.conf";
+        description = ''
+          Path to the wpa_supplicant configuration file. Only used if the
+          configuration is not defined through other options in this module.
+        '';
+      };
     };
   };
 
@@ -211,6 +198,29 @@ in {
       message = ''options networking.wireless."${name}".{psk,pskRaw,auth} are mutually exclusive'';
     });
 
+    networking.wireless.configFile = mkIf (cfg.networks != {} || cfg.extraConfig != "" || cfg.userControlled.enable) (pkgs.writeText "wpa_supplicant.conf" ''
+      ${optionalString cfg.userControlled.enable ''
+        ctrl_interface=DIR=/run/wpa_supplicant GROUP=${cfg.userControlled.group}
+        update_config=1''}
+      ${cfg.extraConfig}
+      ${concatStringsSep "\n" (mapAttrsToList (ssid: config: with config; let
+        key = if psk != null
+          then ''"${psk}"''
+          else pskRaw;
+        baseAuth = if key != null
+          then ''psk=${key}''
+          else ''key_mgmt=NONE'';
+      in ''
+        network={
+          ssid="${ssid}"
+          ${optionalString (priority != null) ''priority=${toString priority}''}
+          ${optionalString hidden "scan_ssid=1"}
+          ${if (auth != null) then auth else baseAuth}
+          ${extraConfig}
+        }
+      '') cfg.networks)}
+    '');
+
     environment.systemPackages =  [ pkgs.wpa_supplicant ];
 
     services.dbus.packages = [ pkgs.wpa_supplicant ];
@@ -233,7 +243,7 @@ in {
       path = [ pkgs.wpa_supplicant ];
 
       script = ''
-        iface_args="-s -u -D${cfg.driver} -c ${configFile}"
+        iface_args="-s -u -D${cfg.driver} -c ${cfg.configFile}"
         ${if ifaces == [] then ''
           for i in $(cd /sys/class/net && echo *); do
             DEVTYPE=
