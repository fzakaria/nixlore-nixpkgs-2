From: "Noah Hendrickson" <nhendrickson@backtrace.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/step-ca: Adding module for step-ca.
Date: Sat, 05 Sep 2020 13:20:24 +0000
Message-ID: <97225.patch.b9fc56839041@nixpkgs.nixlore.dev>
In-Reply-To: <97225@nixpkgs.nixlore.dev>
References: <97225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97225/commits/b9fc5683904127b343a45af8495a2d3a1db7c402
X-GitHub-Login: Church-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/security/step-ca.nix | 76 +++++++++++++++++++++
 1 file changed, 76 insertions(+)
 create mode 100644 nixos/modules/services/security/step-ca.nix

diff --git a/nixos/modules/services/security/step-ca.nix b/nixos/modules/services/security/step-ca.nix
new file mode 100644
index 000000000000..22cc78251f40
--- /dev/null
+++ b/nixos/modules/services/security/step-ca.nix
@@ -0,0 +1,76 @@
+{ config, lib, pkgs, ... }:
+
+let cfg = config.services.step-ca;
+
+in {
+  options = {
+    services.step-ca = {
+      enable = lib.mkEnableOption "Step CA PKI Server.";
+      dataDir = lib.mkOption {
+        type = lib.types.path;
+        default = "/var/lib/step-ca";
+        description = "Directory to store Step CA Service data";
+      };
+      name = lib.mkOption {
+        type = lib.types.str;
+        default = "SmallStep CA";
+        description = "Name of your CA.";
+      };
+      hostname = lib.mkOption {
+        type = lib.types.str;
+        default = "localhost";
+        description = "Hostname/FQDN of your CA.";
+
+      };
+      address = lib.mkOption {
+        type = lib.types.str;
+        default = "";
+        description = "Address to listen at, defaults to all interfaces.";
+      };
+      port = lib.mkOption {
+        type = lib.types.int;
+        default = 9075;
+        description = "Port to listen on.";
+      };
+      passwordFile = lib.mkOption {
+        type = lib.types.str;
+        default = "";
+        description =
+          "Path to file containing password of your first provisioner.";
+      };
+      user = lib.mkOption {
+        type = lib.types.str;
+        default = "admin";
+        description = "";
+      };
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    systemd.services.step-ca = {
+      wantedBy = [ "multi-user.target" ];
+      after = [ "network.target" ];
+      path = [ pkgs.coreutils pkgs.step-ca pkgs.step-cli ];
+      environment = { STEPPATH = "${cfg.dataDir}"; };
+      script = ''
+        mkdir -p ${cfg.dataDir}
+        if [ ! -f "${cfg.dataDir}/ca-is-init" ]; then
+          step ca init --ssh --name ${cfg.name} --dns ${cfg.hostname} \
+            --address ${cfg.address}:${
+              toString cfg.port
+            } --provisioner ${cfg.user}\
+               --password-file ${cfg.passwordFile}
+          touch ${cfg.dataDir}/ca-is-init
+        fi
+        step-ca $(step path)/config/ca.json --password-file ${cfg.passwordFile}
+      '';
+      serviceConfig = {
+        Type = "simple";
+        ExecReload = "/run/current-system/sw/bin/kill -HUP $MAINPID";
+        PIDFile = "step-ca.pid";
+        Restart = "on-failure";
+        WorkingDirectory = cfg.dataDir;
+      };
+    };
+  };
+}
