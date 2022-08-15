From: "Federico Ravasio" <ravasio.federico@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/zfs_exporter: init
Date: Mon, 15 Aug 2022 10:10:15 +0000
Message-ID: <186777.patch.bea681b54991@nixpkgs.nixlore.dev>
In-Reply-To: <186777@nixpkgs.nixlore.dev>
References: <186777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186777/commits/bea681b549911f54bc221743cb74524e1c73862f
X-GitHub-Login: razielgn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../from_md/release-notes/rl-2211.section.xml |  8 ++++
 .../manual/release-notes/rl-2211.section.md   |  2 +
 .../monitoring/prometheus/exporters.nix       |  1 +
 .../monitoring/prometheus/exporters/zfs.nix   | 48 +++++++++++++++++++
 nixos/tests/prometheus-exporters.nix          | 13 +++++
 5 files changed, 72 insertions(+)
 create mode 100644 nixos/modules/services/monitoring/prometheus/exporters/zfs.nix

diff --git a/nixos/doc/manual/from_md/release-notes/rl-2211.section.xml b/nixos/doc/manual/from_md/release-notes/rl-2211.section.xml
index 1eff64df933b..7fcd76a7a19f 100644
--- a/nixos/doc/manual/from_md/release-notes/rl-2211.section.xml
+++ b/nixos/doc/manual/from_md/release-notes/rl-2211.section.xml
@@ -381,6 +381,14 @@
           <link linkend="opt-services.tmate-ssh-server.enable">services.tmate-ssh-server</link>.
         </para>
       </listitem>
+      <listitem>
+        <para>
+          <link xlink:href="https://github.com/pdf/zfs_exporter">Prometheus
+          ZFS exporter</link>, a Prometheus ZFS exporter that reports
+          datasets’ sizes/properties. Available as
+          <link linkend="opt-services.prometheus.exporters">services.prometheus.exporters.zfs</link>.
+        </para>
+      </listitem>
       <listitem>
         <para>
           <link xlink:href="https://www.grafana.com/oss/tempo/">Grafana
diff --git a/nixos/doc/manual/release-notes/rl-2211.section.md b/nixos/doc/manual/release-notes/rl-2211.section.md
index a71a1c23c037..f6266873e908 100644
--- a/nixos/doc/manual/release-notes/rl-2211.section.md
+++ b/nixos/doc/manual/release-notes/rl-2211.section.md
@@ -127,6 +127,8 @@ In addition to numerous new and upgraded packages, this release has the followin
 
 - [tmate-ssh-server](https://github.com/tmate-io/tmate-ssh-server), server side part of [tmate](https://tmate.io/). Available as [services.tmate-ssh-server](#opt-services.tmate-ssh-server.enable).
 
+- [Prometheus ZFS exporter](https://github.com/pdf/zfs_exporter), a Prometheus ZFS exporter that reports datasets' sizes/properties. Available as [services.prometheus.exporters.zfs](#opt-services.prometheus.exporters).
+
 - [Grafana Tempo](https://www.grafana.com/oss/tempo/), a distributed tracing store. Available as [services.tempo](#opt-services.tempo.enable).
 
 - [AusweisApp2](https://www.ausweisapp.bund.de/), the authentication software for the German ID card. Available as [programs.ausweisapp](#opt-programs.ausweisapp.enable).
diff --git a/nixos/modules/services/monitoring/prometheus/exporters.nix b/nixos/modules/services/monitoring/prometheus/exporters.nix
index d9e380d42749..297e754ee289 100644
--- a/nixos/modules/services/monitoring/prometheus/exporters.nix
+++ b/nixos/modules/services/monitoring/prometheus/exporters.nix
@@ -77,6 +77,7 @@ let
     "varnish"
     "wireguard"
     "flow"
+    "zfs"
   ] (name:
     import (./. + "/exporters/${name}.nix") { inherit config lib pkgs options; }
   );
diff --git a/nixos/modules/services/monitoring/prometheus/exporters/zfs.nix b/nixos/modules/services/monitoring/prometheus/exporters/zfs.nix
new file mode 100644
index 000000000000..e4c195bf5aa3
--- /dev/null
+++ b/nixos/modules/services/monitoring/prometheus/exporters/zfs.nix
@@ -0,0 +1,48 @@
+{ config, lib, pkgs, options }:
+
+with lib;
+
+let
+  cfg = config.services.prometheus.exporters.zfs;
+in
+{
+  port = 9134;
+  extraOpts = {
+    enabledCollectors = mkOption {
+      type = types.listOf types.str;
+      default = [];
+      example = [ "dataset-snapshot" ];
+      description = lib.mdDoc ''
+        Collectors to enable. The collectors listed here are enabled in addition to the default ones.
+      '';
+    };
+    disabledCollectors = mkOption {
+      type = types.listOf types.str;
+      default = [];
+      example = [ "dataset-filesystem" ];
+      description = lib.mdDoc ''
+        Collectors to disable which are enabled by default.
+      '';
+    };
+  };
+  serviceOpts = {
+    path = [ pkgs.zfs ]; # NOTE: the exporter shells out to `zpool`
+
+    serviceConfig = {
+      DynamicUser = false;
+      RuntimeDirectory = "prometheus-zfs-exporter";
+      ExecStart = ''
+        ${pkgs.prometheus-zfs-exporter}/bin/zfs_exporter \
+          ${concatMapStringsSep " " (x: "--collector." + x) cfg.enabledCollectors} \
+          ${concatMapStringsSep " " (x: "--no-collector." + x) cfg.disabledCollectors} \
+          --web.listen-address ${cfg.listenAddress}:${toString cfg.port} ${concatStringsSep " " cfg.extraFlags}
+      '';
+
+      # NOTE: because the exporter shells out to `zpool`, we need to allow access only to /dev/zfs. This is
+      # achieved with a combination of DevicePolicy and DeviceAllow.
+      PrivateDevices = lib.mkForce false;
+      DevicePolicy = "closed";
+      DeviceAllow = lib.mkForce [ "/dev/zfs rw" ];
+    };
+  };
+}
diff --git a/nixos/tests/prometheus-exporters.nix b/nixos/tests/prometheus-exporters.nix
index a8737eb504d9..009c44607091 100644
--- a/nixos/tests/prometheus-exporters.nix
+++ b/nixos/tests/prometheus-exporters.nix
@@ -1396,6 +1396,19 @@ let
           )
         '';
       };
+
+    zfs = {
+      exporterConfig = {
+        enable = true;
+      };
+      exporterTest = ''
+        wait_for_unit("prometheus-zfs-exporter.service")
+        wait_for_open_port(9134)
+        wait_until_succeeds(
+          "curl -sSf 'localhost:9134/metrics'"
+        )
+      '';
+    };
   };
 in
 mapAttrs
