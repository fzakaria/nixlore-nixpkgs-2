From: "Alexander Rezvov" <rezvov@majordomo.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/prometheus-junos-exporter: init module
Date: Fri, 27 Aug 2021 10:37:50 +0000
Message-ID: <135893.patch.e419caac3173@nixpkgs.nixlore.dev>
In-Reply-To: <135893@nixpkgs.nixlore.dev>
References: <135893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135893/commits/e419caac31731662e2d32a20eb7a3860a708d920
X-GitHub-Login: arezvov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../monitoring/prometheus/exporters.nix       |  1 +
 .../monitoring/prometheus/exporters/junos.nix | 67 +++++++++++++++++++
 2 files changed, 68 insertions(+)
 create mode 100644 nixos/modules/services/monitoring/prometheus/exporters/junos.nix

diff --git a/nixos/modules/services/monitoring/prometheus/exporters.nix b/nixos/modules/services/monitoring/prometheus/exporters.nix
index 9182c2f2ed87..bbeb529e12d1 100644
--- a/nixos/modules/services/monitoring/prometheus/exporters.nix
+++ b/nixos/modules/services/monitoring/prometheus/exporters.nix
@@ -36,6 +36,7 @@ let
     "influxdb"
     "json"
     "jitsi"
+    "junos"
     "kea"
     "keylight"
     "knot"
diff --git a/nixos/modules/services/monitoring/prometheus/exporters/junos.nix b/nixos/modules/services/monitoring/prometheus/exporters/junos.nix
new file mode 100644
index 000000000000..ad1cd9deea73
--- /dev/null
+++ b/nixos/modules/services/monitoring/prometheus/exporters/junos.nix
@@ -0,0 +1,67 @@
+{ config, lib, pkgs, options }:
+
+with lib;
+
+let
+  cfg = config.services.prometheus.exporters.junos;
+  configFile = pkgs.writeText "junos-exporter.yaml" (builtins.toJSON {
+    devices = cfg.devices;
+    features = {} // (
+      lib.genAttrs cfg.enabledFeatures (x: true) //
+      lib.genAttrs cfg.disabledFeatures (x: false)
+    );
+  });
+in
+{
+  port = 9326;
+  extraOpts = {
+    devices = mkOption {
+      type = types.listOf types.attrs;
+      default = [ ];
+      example = literalExample ''
+        [
+          {
+            host = "router1";
+            username = "user";
+            password = "password";
+          }
+        ]
+      '';
+      description = ''
+        List of JunOS devices
+
+        Check the official documentation for the corresponding YAML
+        settings that can all be used here: <link xlink:href="https://github.com/czerwonk/junos_exporter#config-file" />
+      '';
+    };
+
+    enabledFeatures = mkOption {
+      type = types.listOf types.str;
+      default = [ ];
+      example = [ "environment" "bgp" ];
+      description = ''
+        Features to enable. The features listed here are enabled in addition to the default ones.
+      '';
+    };
+
+    disabledFeatures = mkOption {
+      type = types.listOf types.str;
+      default = [ ];
+      example = [ "environment" "bgp" ];
+      description = ''
+        Features to disable. The features listed here are disabled in addition to the default ones.
+      '';
+    };
+  };
+  serviceOpts = {
+    serviceConfig = {
+      DynamicUser = false;
+      RuntimeDirectory = "prometheus-junos-exporter";
+      ExecStart = ''
+        ${pkgs.prometheus-junos-exporter}/bin/junos_exporter \
+          --web.listen-address ${cfg.listenAddress}:${toString cfg.port} \
+          --config.file ${configFile} ${concatStringsSep " " cfg.extraFlags}
+      '';
+    };
+  };
+}
