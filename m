From: "Bob van der Linden" <bobvanderlinden@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] nixos/asusd: init
Date: Sat, 20 Nov 2021 12:02:31 +0000
Message-ID: <146751.patch.67df18184c95@nixpkgs.nixlore.dev>
In-Reply-To: <146751@nixpkgs.nixlore.dev>
References: <146751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146751/commits/67df18184c95f72b0e2e351529d996d58cd1cffa
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix         |  1 +
 nixos/modules/services/misc/asusd.nix | 76 +++++++++++++++++++++++++++
 2 files changed, 77 insertions(+)
 create mode 100644 nixos/modules/services/misc/asusd.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index d961e2f683bd..9e68ddbe8d87 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -537,6 +537,7 @@
   ./services/misc/airsonic.nix
   ./services/misc/ankisyncd.nix
   ./services/misc/apache-kafka.nix
+  ./services/misc/asusd.nix
   ./services/misc/autofs.nix
   ./services/misc/autorandr.nix
   ./services/misc/bazarr.nix
diff --git a/nixos/modules/services/misc/asusd.nix b/nixos/modules/services/misc/asusd.nix
new file mode 100644
index 000000000000..f10cb0012000
--- /dev/null
+++ b/nixos/modules/services/misc/asusd.nix
@@ -0,0 +1,76 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+let
+  cfg = config.services.asusd;
+  tomlFormat = pkgs.formats.toml {};
+in
+{
+  options = {
+    services.asusd = {
+      enable = mkEnableOption ''
+        an interface for rootless control of system functions for Asus ROG-like laptops.
+
+        This will allow usage of <code>asusctl</code> to control hardware such as fan speeds, keyboard LEDs and graphics modes
+      '';
+      ledmodes = mkOption {
+        type = tomlFormat.type;
+        description = ''
+          <filename>asusd-ledmodes.toml</filename> as a Nix attribute set.
+          See <link xlink:href="https://gitlab.com/asus-linux/asusctl/-/blob/main/data/asusd-ledmodes.toml">asusd-ledmodes.toml</link> for examples.
+        '';
+        default = {};
+      };
+    };
+  };
+
+  config = mkIf cfg.enable {
+    # Set the ledmodes to the packaged ledmodes by default.
+    services.asusd.ledmodes = mkDefault (
+      let
+        # Convert packaged asusd-ledmodes.toml to JSON.
+        json = pkgs.runCommand "asusd-ledmodes.json" {
+            nativeBuildInputs = [ pkgs.remarshal ];
+          } ''
+            toml2json "${pkgs.asusctl}/etc/asusd/asusd-ledmodes.toml" "$out"
+          '';
+        # Convert JSON to Nix attribute-set.
+        attrs = builtins.fromJSON (builtins.readFile json);
+      in attrs
+    );
+
+    environment.systemPackages = with pkgs; [ asusctl ];
+    services.dbus.packages = with pkgs; [ asusctl ];
+
+    # Avoiding adding udev rules file of asusctl as-is due to the reference to systemd.
+    # services.udev.packages = with pkgs; [ asusctl ];
+
+    # See ${pkgs.asusctl}/lib/udev/rules.d/99-asusd.rules
+    services.udev.extraRules = ''
+      ACTION=="add|change", SUBSYSTEM=="input", ENV{ID_VENDOR_ID}=="0b05", ENV{ID_MODEL_ID}=="1[89][a-zA-Z0-9][a-zA-Z0-9]|193b", ENV{ID_TYPE}=="hid", TAG+="systemd", ENV{SYSTEMD_WANTS}="asusd.service"
+      ACTION=="add|remove", SUBSYSTEM=="input", ENV{ID_VENDOR_ID}=="0b05", ENV{ID_MODEL_ID}=="1[89][a-zA-Z0-9][a-zA-Z0-9]|193b", RUN+="${pkgs.systemd}/bin/systemctl restart asusd.service"
+    '';
+
+    environment.etc."asusd/asusd-ledmodes.toml".source = tomlFormat.generate "asusd-ledmodes.toml" cfg.ledmodes;
+
+    systemd.services.asusd = {
+      description = "Asus Control Daemon";
+      wantedBy = [ "multi-user.target" ];
+      wants = [ "dbus.socket" ];
+      environment.IS_SERVICE = "1";
+      unitConfig = {
+        StartLimitInterval = 200;
+        StartLimitBurst = 2;
+      };
+      serviceConfig = {
+        Type = "dbus";
+        BusName = "org.asuslinux.Daemon";
+        SELinuxContext = "system_u:system_r:unconfined_t:s0";
+        ExecStart = "${pkgs.asusctl}/bin/asusd";
+        ConfigurationDirectory = "asusd";
+        Restart = "always";
+        RestartSec = "1s";
+      };
+    };
+  };
+}
