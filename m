From: "Rovanion Luckey" <rovanion.luckey@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/prometheus: Added system tests for prometheus-slurm-exporter
Date: Fri, 05 Feb 2021 11:02:45 +0000
Message-ID: <112010.patch.3d5812516e5e@nixpkgs.nixlore.dev>
In-Reply-To: <112010@nixpkgs.nixlore.dev>
References: <112010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112010/commits/3d5812516e5ea4cdc2cc8aa4018f50f992fd2254
X-GitHub-Login: Rovanion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../monitoring/prometheus/exporters/slurm.nix |  5 ++--
 nixos/tests/prometheus-exporters.nix          | 29 +++++++++++++++++++
 2 files changed, 32 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/monitoring/prometheus/exporters/slurm.nix b/nixos/modules/services/monitoring/prometheus/exporters/slurm.nix
index 00bd49361433..b68f36dd4593 100644
--- a/nixos/modules/services/monitoring/prometheus/exporters/slurm.nix
+++ b/nixos/modules/services/monitoring/prometheus/exporters/slurm.nix
@@ -10,10 +10,11 @@ in
   serviceOpts = {
     serviceConfig = {
       ExecStart = ''
-        ${pkgs.prometheus-slurm-exporter}/bin/slurm_exporter \
-          -web.listen-address ${cfg.listenAddress}:${toString cfg.port} \
+        ${pkgs.prometheus-slurm-exporter}/bin/prometheus-slurm-exporter \
+          --listen-address "${cfg.listenAddress}:${toString cfg.port}" \
           ${concatStringsSep " \\\n  " cfg.extraFlags}
       '';
+      Environment = [ "PATH=${pkgs.slurm}/bin/" ];
     };
   };
 }
diff --git a/nixos/tests/prometheus-exporters.nix b/nixos/tests/prometheus-exporters.nix
index 89d17c9de8c0..5014cdde6292 100644
--- a/nixos/tests/prometheus-exporters.nix
+++ b/nixos/tests/prometheus-exporters.nix
@@ -699,6 +699,35 @@ let
       '';
     };
 
+    slurm = {
+      exporterConfig = {
+        enable = true;
+      };
+      exporterTest = ''
+        wait_for_unit("slurmctld.service")
+        succeed("sinfo")
+        wait_for_unit("prometheus-slurm-exporter.service")
+        wait_for_open_port(9341)
+        wait_until_succeeds(
+            "curl -sSf localhost:9341/metrics | grep '{}' | grep -qv ' 0$'".format(
+                "slurm_cpus_idle"
+            )
+        )
+      '';
+      metricProvider = {
+        services.slurm = {
+          server.enable = true;
+          client.enable = true;
+          controlMachine = "slurm";
+          nodeName = [ "slurm CPUs=1 State=UNKNOWN" ];
+          partitionName = [ "debug Nodes=slurm Default=YES MaxTime=INFINITE State=UP" ];
+        };
+        systemd.tmpfiles.rules = [
+          "f /etc/munge/munge.key 0400 munge munge - mungeverryweakkeybuteasytointegratoinatest"
+        ];
+      };
+    };
+
     smokeping = {
       exporterConfig = {
         enable = true;
