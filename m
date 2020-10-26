From: "Edmund Wu" <fangkazuto@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] nixos/pulseaudio: hsphfpd support
Date: Mon, 26 Oct 2020 19:55:20 +0000
Message-ID: <101787.patch.1ebb034d9a4c@nixpkgs.nixlore.dev>
In-Reply-To: <101787@nixpkgs.nixlore.dev>
References: <101787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101787/commits/1ebb034d9a4c29cac77f5216e16b9c12589fc525
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/pulseaudio.nix | 39 +++++++++++++++++++++++++++++
 1 file changed, 39 insertions(+)

diff --git a/nixos/modules/config/pulseaudio.nix b/nixos/modules/config/pulseaudio.nix
index 3939d6aa2d8a..da61a1beef12 100644
--- a/nixos/modules/config/pulseaudio.nix
+++ b/nixos/modules/config/pulseaudio.nix
@@ -92,6 +92,14 @@ in {
         '';
       };
 
+      hsphfpd.enable = mkOption {
+        type = types.bool;
+        default = false;
+        description = ''
+          Whether to enable the hsphfpd[-prototype] implementation.
+        '';
+      };
+
       systemWide = mkOption {
         type = types.bool;
         default = false;
@@ -222,6 +230,37 @@ in {
       hardware.pulseaudio.configFile = mkDefault "${getBin overriddenPackage}/etc/pulse/default.pa";
     }
 
+    (mkIf cfg.hsphfpd.enable {
+      environment.systemPackages = [ pkgs.hsphfpd ];
+      services.dbus.packages = [ pkgs.hsphfpd ];
+
+      systemd.services.hsphfpd = {
+        after = [ "bluetooth.service" ];
+        requires = [ "bluetooth.service" ];
+        wantedBy = [ "multi-user.target" ];
+
+        description = "A prototype implementation used for connecting HSP/HFP Bluetooth devices";
+        serviceConfig.ExecStart = "${pkgs.hsphfpd}/bin/hsphfpd.pl";
+      };
+
+      systemd.user.services.telephony_client = {
+        after = [ "pulseaudio.service" ];
+        wantedBy = [ "default.target"];
+
+        description = "telephony_client for hsphfpd";
+        serviceConfig.ExecStart = "${pkgs.hsphfpd}/bin/telephony_client.pl";
+      };
+
+      systemd.user.services.audio_client = {
+        after = [ "pulseaudio.service" ];
+        wantedBy = [ "default.target"];
+
+        enable = cfg.package != pkgs.pulseaudio-hsphfpd;
+        description = "audio_client for hsphfpd";
+        serviceConfig.ExecStart = "${pkgs.hsphfpd}/bin/audio_client.pl";
+      };
+    })
+
     (mkIf cfg.enable {
       environment.systemPackages = [ overriddenPackage ];
 
