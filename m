From: "Sumner Evans" <me@sumnerevans.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/pantalaimon: add pantalaimon service
Date: Sat, 29 May 2021 16:57:57 +0000
Message-ID: <124882.patch.52719497fd2e@nixpkgs.nixlore.dev>
In-Reply-To: <124882@nixpkgs.nixlore.dev>
References: <124882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124882/commits/52719497fd2ed25e7ad5961e64e0ca851bb294b2
X-GitHub-Login: sumnerevans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |  1 +
 nixos/modules/services/matrix/pantalaimon.nix | 70 +++++++++++++++++++
 2 files changed, 71 insertions(+)
 create mode 100644 nixos/modules/services/matrix/pantalaimon.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index aa4e2ccc46bc..9c37068c87ed 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -455,6 +455,7 @@
   ./services/mail/roundcube.nix
   ./services/mail/sympa.nix
   ./services/mail/nullmailer.nix
+  ./services/matrix/pantalaimon.nix
   ./services/misc/airsonic.nix
   ./services/misc/ankisyncd.nix
   ./services/misc/apache-kafka.nix
diff --git a/nixos/modules/services/matrix/pantalaimon.nix b/nixos/modules/services/matrix/pantalaimon.nix
new file mode 100644
index 000000000000..c2582da1139e
--- /dev/null
+++ b/nixos/modules/services/matrix/pantalaimon.nix
@@ -0,0 +1,70 @@
+{ config, pkgs, lib, ... }:
+
+with lib;
+
+let
+  cfg = config.services.pantalaimon;
+  settingsFormat = pkgs.formats.ini {};
+  settingsFile = settingsFormat.generate "pantalaimon.conf" cfg.settings;
+in
+{
+  options = {
+    services.pantalaimon = {
+      enable = mkEnableOption "Pantalaimon, a E2EE aware proxy daemon for Matrix clients";
+
+      package = mkOption {
+        type = types.package;
+        default = pkgs.pantalaimon.override { enableDbusUi = false; };
+        description = ''
+          An overridable package specifying the package that Pantalaimon will
+          use. Note, for this to work, you should not enable the DBUS UI in
+          your derivation.
+        '';
+      };
+
+      settings = mkOption rec {
+        inherit (settingsFormat) type;
+        description = ''
+          Settings for the Pantalaimon daemon. See an example upstream:
+          https://github.com/matrix-org/pantalaimon/blob/master/contrib/pantalaimon.conf
+        '';
+        example = {
+          Default = {
+            LogLevel = "Debug";
+            Notifications = "Off";
+          };
+
+          local-matrix = {
+            Homeserver = "http://localhost:8008";
+            ListenAddress = "localhost";
+            ListenPort = 8009;
+            SSL = true;
+            IgnoreVerification = false;
+            UseKeyring = true;
+          };
+        };
+      };
+    };
+  };
+
+  config = mkIf cfg.enable {
+    systemd.services.pantalaimon = {
+      description = "Pantalaimon E2E Matrix reverse proxy";
+
+      wantedBy = [ "multi-user.target" ];
+      wants = [ "network-online.target" ];
+      after = [ "network-online.target" ];
+
+      serviceConfig = {
+        Type = "simple";
+        Restart = "always";
+
+        ExecStart = ''
+          ${cfg.package}/bin/pantalaimon --config=${settingsFile}
+        '';
+      };
+    };
+  };
+
+  meta.maintainers = with maintainers; [ sumnerevans ];
+}
