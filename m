From: "Christian Kampka" <christian@kampka.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] prometheus-aggregate-exporter: add module
Date: Sun, 18 Dec 2022 13:27:04 +0000
Message-ID: <206703.patch.3f13bed53c42@nixpkgs.nixlore.dev>
In-Reply-To: <206703@nixpkgs.nixlore.dev>
References: <206703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206703/commits/3f13bed53c42fca1694e8d1d6938638ef1acf551
X-GitHub-Login: kampka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../monitoring/prometheus/exporters.nix       |  1 +
 .../prometheus/exporters/aggregate.nix        | 41 +++++++++++++++++++
 nixos/tests/prometheus-exporters.nix          | 13 ++++++
 3 files changed, 55 insertions(+)
 create mode 100644 nixos/modules/services/monitoring/prometheus/exporters/aggregate.nix

diff --git a/nixos/modules/services/monitoring/prometheus/exporters.nix b/nixos/modules/services/monitoring/prometheus/exporters.nix
index 2451f46ba7d7..97258697c7c0 100644
--- a/nixos/modules/services/monitoring/prometheus/exporters.nix
+++ b/nixos/modules/services/monitoring/prometheus/exporters.nix
@@ -21,6 +21,7 @@ let
   #  `serviceOpts.script` or `serviceOpts.serviceConfig.ExecStart`
 
   exporterOpts = genAttrs [
+    "aggregate"
     "apcupsd"
     "artifactory"
     "bind"
diff --git a/nixos/modules/services/monitoring/prometheus/exporters/aggregate.nix b/nixos/modules/services/monitoring/prometheus/exporters/aggregate.nix
new file mode 100644
index 000000000000..7648a5283b58
--- /dev/null
+++ b/nixos/modules/services/monitoring/prometheus/exporters/aggregate.nix
@@ -0,0 +1,41 @@
+{
+  config,
+  lib,
+  pkgs,
+  options,
+}:
+with lib; let
+  cfg = config.services.prometheus.exporters.aggregate;
+
+  enabledExporters = lib.filterAttrs (name: value: value.enable) (lib.filterAttrs (name: value: name != "aggregate" && name != "assertions" && name != "warnings") config.services.prometheus.exporters);
+in {
+  port = 9999;
+  extraOpts = {
+    enableLocalExporters = mkOption {
+      type = types.bool;
+      default = true;
+      description = lib.mdDoc ''
+        Enables aggregation for all locally enabled exporters
+      '';
+    };
+    exporters = mkOption {
+      type = types.listOf types.str;
+      default = [];
+      example = ["http://localhost:8080/metrics"];
+      description = lib.mdDoc ''
+        Addresses of additional exporters to be aggregated.
+      '';
+    };
+  };
+  serviceOpts = {
+    serviceConfig = {
+      ExecStart = let
+        aggregates = lib.concatStringsSep "," ((lib.attrValues (lib.mapAttrs (name: value: "${name}=http://localhost:${builtins.toString value.port}/metrics") enabledExporters)) ++ cfg.exporters);
+      in ''
+        ${pkgs.prometheus-aggregate-exporter}/bin/aggregate_exporter \
+          -targets "${aggregates}" \
+          -server.bind ${cfg.listenAddress}:${toString cfg.port} ${concatStringsSep " " cfg.extraFlags}
+      '';
+    };
+  };
+}
diff --git a/nixos/tests/prometheus-exporters.nix b/nixos/tests/prometheus-exporters.nix
index 7264bd5a498a..e0c797ee009c 100644
--- a/nixos/tests/prometheus-exporters.nix
+++ b/nixos/tests/prometheus-exporters.nix
@@ -59,6 +59,19 @@ let
   */
 
   exporterTests = {
+    aggregate = {
+      exporterConfig = {
+        enable = true;
+      };
+      metricProvider = {
+        services.prometheus.exporters.node.enable = true;
+      };
+      exporterTest = ''
+        wait_for_unit("prometheus-aggregate-exporter.service")
+        wait_for_open_port(9999)
+        succeed("curl -sSf http://localhost:9999/metrics | grep 'node_procs_running'")
+      '';
+    };
     apcupsd = {
       exporterConfig = {
         enable = true;
