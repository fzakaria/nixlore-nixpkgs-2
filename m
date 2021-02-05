From: "Rovanion Luckey" <rovanion.luckey@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/prometheus: Added prometheus slurm exporter service
Date: Fri, 05 Feb 2021 11:02:44 +0000
Message-ID: <112010.patch.e7fe9731f9a6@nixpkgs.nixlore.dev>
In-Reply-To: <112010@nixpkgs.nixlore.dev>
References: <112010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112010/commits/e7fe9731f9a663b92da1599e5a094e7d3ac53e9e
X-GitHub-Login: Rovanion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../monitoring/prometheus/exporters.nix       |  1 +
 .../monitoring/prometheus/exporters/slurm.nix | 19 +++++++++++++++++++
 2 files changed, 20 insertions(+)
 create mode 100644 nixos/modules/services/monitoring/prometheus/exporters/slurm.nix

diff --git a/nixos/modules/services/monitoring/prometheus/exporters.nix b/nixos/modules/services/monitoring/prometheus/exporters.nix
index 1fd85c66f843..aa6c36aecf5b 100644
--- a/nixos/modules/services/monitoring/prometheus/exporters.nix
+++ b/nixos/modules/services/monitoring/prometheus/exporters.nix
@@ -47,6 +47,7 @@ let
     "redis"
     "rspamd"
     "rtl_433"
+    "slurm"
     "snmp"
     "smokeping"
     "sql"
diff --git a/nixos/modules/services/monitoring/prometheus/exporters/slurm.nix b/nixos/modules/services/monitoring/prometheus/exporters/slurm.nix
new file mode 100644
index 000000000000..00bd49361433
--- /dev/null
+++ b/nixos/modules/services/monitoring/prometheus/exporters/slurm.nix
@@ -0,0 +1,19 @@
+{ config, lib, pkgs, options }:
+
+with lib;
+
+let
+  cfg = config.services.prometheus.exporters.slurm;
+in
+{
+  port = 9341;
+  serviceOpts = {
+    serviceConfig = {
+      ExecStart = ''
+        ${pkgs.prometheus-slurm-exporter}/bin/slurm_exporter \
+          -web.listen-address ${cfg.listenAddress}:${toString cfg.port} \
+          ${concatStringsSep " \\\n  " cfg.extraFlags}
+      '';
+    };
+  };
+}
