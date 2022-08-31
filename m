From: "Martin Milata" <martin@martinmilata.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/alertmanager-executor: init
Date: Wed, 31 Aug 2022 14:28:15 +0000
Message-ID: <189119.patch.00c4d9711556@nixpkgs.nixlore.dev>
In-Reply-To: <189119@nixpkgs.nixlore.dev>
References: <189119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189119/commits/00c4d97115567a6b880d91ee11a7a44978e5159f
X-GitHub-Login: mmilata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |   1 +
 .../monitoring/alertmanager-executor.nix      | 118 ++++++++++++++++++
 nixos/tests/alertmanager-executor.nix         |  27 ++++
 nixos/tests/all-tests.nix                     |   1 +
 4 files changed, 147 insertions(+)
 create mode 100644 nixos/modules/services/monitoring/alertmanager-executor.nix
 create mode 100644 nixos/tests/alertmanager-executor.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 06979a4df508..8cd7269f0664 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -898,6 +898,7 @@
   ./services/monitoring/alerta.nix
   ./services/monitoring/alloy.nix
   ./services/monitoring/amazon-cloudwatch-agent.nix
+  ./services/monitoring/alertmanager-executor.nix
   ./services/monitoring/apcupsd.nix
   ./services/monitoring/arbtt.nix
   ./services/monitoring/below.nix
diff --git a/nixos/modules/services/monitoring/alertmanager-executor.nix b/nixos/modules/services/monitoring/alertmanager-executor.nix
new file mode 100644
index 000000000000..8d84898c417e
--- /dev/null
+++ b/nixos/modules/services/monitoring/alertmanager-executor.nix
@@ -0,0 +1,118 @@
+{
+  config,
+  pkgs,
+  lib,
+  ...
+}:
+
+with lib;
+
+let
+  cfg = config.services.alertmanager-executor;
+  settingsFormat = pkgs.formats.yaml { };
+in
+{
+  options = {
+    services.alertmanager-executor = {
+      enable = mkEnableOption "alertmanager-executor (aka prometheus-am-executor)";
+
+      user = mkOption {
+        type = types.str;
+        default = "alertmanager-executor";
+        description = "User to run the service and executed commands under.";
+      };
+
+      group = mkOption {
+        type = types.str;
+        default = "alertmanager-executor";
+        description = "Group to run the service and executed commands under.";
+      };
+
+      extraFlags = mkOption {
+        type = types.listOf types.str;
+        default = [ ];
+        example = [ "-v" ];
+        description = "Extra flags passed to the program.";
+      };
+
+      settings = mkOption {
+        type = settingsFormat.type;
+        default = { };
+        example = {
+          listen_address = "localhost:23222";
+          commands = [
+            {
+              cmd = "echo";
+              args = [
+                "alert"
+                "firing"
+              ];
+            }
+          ];
+        };
+        description = ''
+          Configuration for alertmanager-executor. Documentation:
+          <https://github.com/imgix/prometheus-am-executor#configuration-file-format>.
+
+          Please note that depending on the command you are executing you may have
+          to loosen the {manpage}`systemd.exec(5)` sandboxing settings
+          under {option}`systemd.services.alertmanager-executor.serviceConfig`.
+        '';
+      };
+    };
+  };
+
+  config = mkIf cfg.enable {
+    users.users = optionalAttrs (cfg.user == "alertmanager-executor") {
+      alertmanager-executor = {
+        description = "Execute command based on Prometheus alerts";
+        isSystemUser = true;
+        group = cfg.group;
+      };
+    };
+
+    users.groups = optionalAttrs (cfg.group == "alertmanager-executor") {
+      alertmanager-executor = { };
+    };
+
+    systemd.services.alertmanager-executor = {
+      description = "Execute command based on Prometheus alerts";
+      wantedBy = [ "multi-user.target" ];
+      after = [ "networking.target" ];
+      serviceConfig = {
+        ExecStart = "${pkgs.alertmanager-executor}/bin/prometheus-am-executor ${escapeShellArgs cfg.extraFlags} -f ${settingsFormat.generate "executor.yaml" cfg.settings}";
+        User = cfg.user;
+        Group = cfg.group;
+        StateDirectory = "alertmanager-executor";
+
+        UMask = "0077";
+        ProtectSystem = "strict";
+        NoNewPrivileges = true;
+        PrivateDevices = true;
+        PrivateMounts = true;
+        PrivateTmp = true;
+        ProtectClock = true;
+        ProtectControlGroups = true;
+        ProtectHome = true;
+        ProtectHostname = true;
+        ProtectKernelLogs = true;
+        ProtectKernelModules = true;
+        ProtectKernelTunables = true;
+        ProtectProc = true;
+        RestrictAddressFamilies = [
+          "AF_INET"
+          "AF_INET6"
+        ];
+        RestrictNamespaces = true;
+        RestrictRealtime = true;
+        RestrictSUIDSGID = true;
+        SystemCallArchitectures = "native";
+        SystemCallFilter = "@system-service";
+        LockPersonality = true;
+        MemoryDenyWriteExecute = true;
+        RemoveIPC = true;
+        CapabilityBoundingSet = "";
+      };
+    };
+  };
+}
diff --git a/nixos/tests/alertmanager-executor.nix b/nixos/tests/alertmanager-executor.nix
new file mode 100644
index 000000000000..a4c5f970299a
--- /dev/null
+++ b/nixos/tests/alertmanager-executor.nix
@@ -0,0 +1,27 @@
+import ./make-test-python.nix (
+  { pkgs, lib, ... }:
+
+  {
+    name = "alertmanager-executor";
+    meta.maintainers = with lib.maintainers; [ mmilata ];
+
+    nodes.machine =
+      { pkgs, ... }:
+      {
+        services.alertmanager-executor = {
+          enable = true;
+          settings = {
+            listen_address = "localhost:20202";
+            extraFlags = [ "-v" ];
+            commands = [ { cmd = "${pkgs.hello}/bin/hello"; } ];
+          };
+        };
+      };
+
+    testScript = ''
+      start_all()
+      machine.wait_for_unit("alertmanager-executor.service")
+      machine.wait_for_open_port(20202)
+    '';
+  }
+)
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 613ff1314488..50b54b1ac84a 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -116,6 +116,7 @@ in {
   airsonic = handleTest ./airsonic.nix {};
   akkoma = handleTestOn [ "x86_64-linux" "aarch64-linux" ] ./akkoma.nix {};
   akkoma-confined = handleTestOn [ "x86_64-linux" "aarch64-linux" ] ./akkoma.nix { confined = true; };
+  alertmanager-executor = handleTest ./alertmanager-executor.nix {};
   alice-lg = handleTest ./alice-lg.nix {};
   alloy = handleTest ./alloy.nix {};
   allTerminfo = handleTest ./all-terminfo.nix {};
