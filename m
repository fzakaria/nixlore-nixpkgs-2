From: "Edmund Wu" <fangkazuto@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] nixos: move hsphfpd options to bluetooth.nix
Date: Mon, 26 Oct 2020 19:55:21 +0000
Message-ID: <101787.patch.862dab9e892a@nixpkgs.nixlore.dev>
In-Reply-To: <101787@nixpkgs.nixlore.dev>
References: <101787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101787/commits/862dab9e892a954494238efa8133195ef5ea4117
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No special reason, it's just since Pipewire also integrates with hsphfpd
---
 nixos/modules/config/pulseaudio.nix           | 31 +------------------
 nixos/modules/services/hardware/bluetooth.nix | 31 ++++++++++++++++---
 2 files changed, 28 insertions(+), 34 deletions(-)

diff --git a/nixos/modules/config/pulseaudio.nix b/nixos/modules/config/pulseaudio.nix
index da61a1beef12..04edfee022e0 100644
--- a/nixos/modules/config/pulseaudio.nix
+++ b/nixos/modules/config/pulseaudio.nix
@@ -92,14 +92,6 @@ in {
         '';
       };
 
-      hsphfpd.enable = mkOption {
-        type = types.bool;
-        default = false;
-        description = ''
-          Whether to enable the hsphfpd[-prototype] implementation.
-        '';
-      };
-
       systemWide = mkOption {
         type = types.bool;
         default = false;
@@ -230,32 +222,11 @@ in {
       hardware.pulseaudio.configFile = mkDefault "${getBin overriddenPackage}/etc/pulse/default.pa";
     }
 
-    (mkIf cfg.hsphfpd.enable {
-      environment.systemPackages = [ pkgs.hsphfpd ];
-      services.dbus.packages = [ pkgs.hsphfpd ];
-
-      systemd.services.hsphfpd = {
-        after = [ "bluetooth.service" ];
-        requires = [ "bluetooth.service" ];
-        wantedBy = [ "multi-user.target" ];
-
-        description = "A prototype implementation used for connecting HSP/HFP Bluetooth devices";
-        serviceConfig.ExecStart = "${pkgs.hsphfpd}/bin/hsphfpd.pl";
-      };
-
-      systemd.user.services.telephony_client = {
-        after = [ "pulseaudio.service" ];
-        wantedBy = [ "default.target"];
-
-        description = "telephony_client for hsphfpd";
-        serviceConfig.ExecStart = "${pkgs.hsphfpd}/bin/telephony_client.pl";
-      };
-
+    (mkIf (cfg.enable && config.hardware.bluetooth.hsphfpd.enable && cfg.package != pkgs.pulseaudio-hsphfpd) {
       systemd.user.services.audio_client = {
         after = [ "pulseaudio.service" ];
         wantedBy = [ "default.target"];
 
-        enable = cfg.package != pkgs.pulseaudio-hsphfpd;
         description = "audio_client for hsphfpd";
         serviceConfig.ExecStart = "${pkgs.hsphfpd}/bin/audio_client.pl";
       };
diff --git a/nixos/modules/services/hardware/bluetooth.nix b/nixos/modules/services/hardware/bluetooth.nix
index dfa39e7f6024..b9f2fa9d6073 100644
--- a/nixos/modules/services/hardware/bluetooth.nix
+++ b/nixos/modules/services/hardware/bluetooth.nix
@@ -14,6 +14,7 @@ in {
 
     hardware.bluetooth = {
       enable = mkEnableOption "support for Bluetooth";
+      hsphfpd.enable = mkEnableOption "support for hsphfpd[-profotype] implementation";
 
       powerOnBoot = mkOption {
         type    = types.bool;
@@ -72,7 +73,8 @@ in {
       };
     };
 
-    environment.systemPackages = [ bluez-bluetooth ];
+    environment.systemPackages = [ bluez-bluetooth ]
+      ++ optionals cfg.hsphfpd.enable [ pkgs.hsphfpd ];
 
     environment.etc."bluetooth/main.conf"= {
       source = pkgs.writeText "main.conf"
@@ -80,7 +82,8 @@ in {
     };
 
     services.udev.packages = [ bluez-bluetooth ];
-    services.dbus.packages = [ bluez-bluetooth ];
+    services.dbus.packages = [ bluez-bluetooth ]
+      ++ optionals cfg.hsphfpd.enable [ pkgs.hsphfpd ];
     systemd.packages       = [ bluez-bluetooth ];
 
     systemd.services = {
@@ -88,11 +91,31 @@ in {
         wantedBy = [ "bluetooth.target" ];
         aliases  = [ "dbus-org.bluez.service" ];
       };
-    };
+    }
+      // (optionalAttrs cfg.hsphfpd.enable {
+        hsphfpd = {
+          after = [ "bluetooth.service" ];
+          requires = [ "bluetooth.service" ];
+          wantedBy = [ "multi-user.target" ];
+
+          description = "A prototype implementation used for connecting HSP/HFP Bluetooth devices";
+          serviceConfig.ExecStart = "${pkgs.hsphfpd}/bin/hsphfpd.pl";
+        };
+      })
+      ;
 
     systemd.user.services = {
       obex.aliases = [ "dbus-org.bluez.obex.service" ];
-    };
+    }
+      // (optionalAttrs cfg.hsphfpd.enable {
+        telephony_client = {
+          wantedBy = [ "default.target"];
+
+          description = "telephony_client for hsphfpd";
+          serviceConfig.ExecStart = "${pkgs.hsphfpd}/bin/telephony_client.pl";
+        };
+      })
+      ;
 
   };
 
