From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/prometheus-fronius-exporter: init
Date: Sun, 23 Apr 2023 19:20:11 +0000
Message-ID: <227865.patch.d45c578c09c6@nixpkgs.nixlore.dev>
In-Reply-To: <227865@nixpkgs.nixlore.dev>
References: <227865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227865/commits/d45c578c09c6a7fd38847d992683f51cc112ee35
X-GitHub-Login: 0x4A6F
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../monitoring/prometheus/exporters.nix       |  1 +
 .../prometheus/exporters/fronius.nix          | 79 +++++++++++++++++++
 nixos/tests/prometheus-exporters.nix          | 14 ++++
 3 files changed, 94 insertions(+)
 create mode 100644 nixos/modules/services/monitoring/prometheus/exporters/fronius.nix

diff --git a/nixos/modules/services/monitoring/prometheus/exporters.nix b/nixos/modules/services/monitoring/prometheus/exporters.nix
index 235296168934..e81abd68a861 100644
--- a/nixos/modules/services/monitoring/prometheus/exporters.nix
+++ b/nixos/modules/services/monitoring/prometheus/exporters.nix
@@ -35,6 +35,7 @@ let
     "dovecot"
     "fastly"
     "fritzbox"
+    "fronius"
     "graphite"
     "influxdb"
     "ipmi"
diff --git a/nixos/modules/services/monitoring/prometheus/exporters/fronius.nix b/nixos/modules/services/monitoring/prometheus/exporters/fronius.nix
new file mode 100644
index 000000000000..2749fb370506
--- /dev/null
+++ b/nixos/modules/services/monitoring/prometheus/exporters/fronius.nix
@@ -0,0 +1,79 @@
+{ config, lib, pkgs, options }:
+
+with lib;
+
+let
+  cfg = config.services.prometheus.exporters.fronius;
+in
+{
+  port = 8080;
+  extraOpts = {
+    symo = {
+      url = mkOption {
+        type = types.str;
+        description = lib.mdDoc ''
+          Target base URL of Fronius Symo device. (default "http://symo.ip.or.hostname")
+        '';
+      };
+      enable-archive = mkOption {
+        type = types.bool;
+        description = lib.mdDoc ''
+          Enable/disable scraping of archive data (default true), at least one of archive/power-flow has to be enabled
+        '';
+        default = true;
+      };
+      enable-power-flow = mkOption {
+        type = types.bool;
+        description = lib.mdDoc ''
+          Enable/disable scraping of power flow data (default true), at least one of archive/power-flow has to be enabled
+        '';
+        default = true;
+      };
+      header = mkOption {
+        type = types.nullOr types.str;
+        description = lib.mdDoc ''
+          List of "key: value" headers to append to the requests going to Fronius Symo. Example: --symo.header "authorization=Basic <base64>".
+        '';
+        default = null;
+      };
+      timeout = mkOption {
+        type = types.nullOr types.str;
+        description = lib.mdDoc ''
+          Timeout in seconds when collecting metrics from Fronius Symo. Should not be larger than the scrape interval. (default 5)
+        '';
+        default = "5s";
+      };
+    };
+    log.level = mkOption {
+      type = types.nullOr types.str;
+      description = lib.mdDoc ''
+        Logging level. (default "info")
+      '';
+      default = "info";
+    };
+  };
+  serviceOpts = {
+    serviceConfig = {
+      Environment = [
+        ## IP Address to bind to listen for Prometheus scrapes.
+        "BIND_ADDR=${cfg.listenAddress}:${toString cfg.port}"
+        ## Target URL of Fronius Symo device.
+        "SYMO__URL=${cfg.symo.url}"
+        ## Enable/disable scraping of archive data
+        "SYMO__ENABLE_ARCHIVE=${lib.boolToString cfg.symo.enable-archive}"
+        ## Enable/disable scraping of power flow data
+        "SYMO__ENABLE_POWER_FLOW=${lib.boolToString cfg.symo.enable-power-flow}"
+      ]
+        ## Comma-separated List of "key: value" headers to append to the requests going to Fronius Symo. Example: "authorization=Basic <base64>".
+        ++ lib.optional (cfg.symo.header != null) "SYMO__HEADER=${cfg.symo.header}"
+        ## Logging level.
+        ++ lib.optional (cfg.log.level != null) "LOG__LEVEL=${cfg.log.level}"
+        ## Timeout in seconds when collecting metrics from Fronius Symo. Should not be larger than the scrape interval.
+        ++ lib.optional (cfg.symo.timeout != null) "SYMO__TIMEOUT=${cfg.symo.timeout}"
+      ;
+      ExecStart = ''
+        ${pkgs.prometheus-fronius-exporter}/bin/fronius-exporter
+      '';
+    };
+  };
+}
diff --git a/nixos/tests/prometheus-exporters.nix b/nixos/tests/prometheus-exporters.nix
index a69f2347b54b..454f89f75763 100644
--- a/nixos/tests/prometheus-exporters.nix
+++ b/nixos/tests/prometheus-exporters.nix
@@ -284,6 +284,20 @@ let
       '';
     };
 
+    fronius = {
+      exporterConfig = {
+        enable = true;
+        symo.url = "http://localhost";
+      };
+      exporterTest = ''
+        wait_for_unit("prometheus-fronius-exporter.service")
+        wait_for_open_port(8080)
+        wait_until_succeeds(
+            "curl -sSf 'localhost:8080/metrics' | grep 'fronius_scrape_error_count'"
+        )
+      '';
+    };
+
     graphite = {
       exporterConfig = {
         enable = true;
