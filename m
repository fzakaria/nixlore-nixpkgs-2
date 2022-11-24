From: "mfenniak" <mfenniak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unifi-poller -> unpoller
Date: Thu, 24 Nov 2022 17:21:59 +0000
Message-ID: <202708.patch.3503c28ee902@nixpkgs.nixlore.dev>
In-Reply-To: <202708@nixpkgs.nixlore.dev>
References: <202708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202708/commits/3503c28ee90240a9c7e78fda0838c7037198404e
X-GitHub-Login: mfenniak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../from_md/release-notes/rl-2305.section.xml |   7 +
 .../manual/release-notes/rl-2305.section.md   |   2 +
 nixos/modules/module-list.nix                 |   2 +-
 .../monitoring/prometheus/exporters.nix       |   2 +-
 .../prometheus/exporters/unifi-poller.nix     |  37 --
 .../prometheus/exporters/unpoller.nix         |  37 ++
 .../services/monitoring/unifi-poller.nix      | 318 ------------------
 .../modules/services/monitoring/unpoller.nix  | 318 ++++++++++++++++++
 nixos/tests/prometheus-exporters.nix          |   8 +-
 .../monitoring/unifi-poller/default.nix       |  34 --
 pkgs/servers/monitoring/unpoller/default.nix  |  34 ++
 pkgs/top-level/aliases.nix                    |   3 +-
 pkgs/top-level/all-packages.nix               |   2 +-
 13 files changed, 407 insertions(+), 397 deletions(-)
 delete mode 100644 nixos/modules/services/monitoring/prometheus/exporters/unifi-poller.nix
 create mode 100644 nixos/modules/services/monitoring/prometheus/exporters/unpoller.nix
 delete mode 100644 nixos/modules/services/monitoring/unifi-poller.nix
 create mode 100644 nixos/modules/services/monitoring/unpoller.nix
 delete mode 100644 pkgs/servers/monitoring/unifi-poller/default.nix
 create mode 100644 pkgs/servers/monitoring/unpoller/default.nix

diff --git a/nixos/doc/manual/from_md/release-notes/rl-2305.section.xml b/nixos/doc/manual/from_md/release-notes/rl-2305.section.xml
index da765edcd08e..0007ebe06cc8 100644
--- a/nixos/doc/manual/from_md/release-notes/rl-2305.section.xml
+++ b/nixos/doc/manual/from_md/release-notes/rl-2305.section.xml
@@ -76,6 +76,13 @@
           relying on this should provide their own implementation.
         </para>
       </listitem>
+      <listitem>
+        <para>
+          <literal>services.prometheus.exporters.unifi-poller</literal>
+          has been renamed to
+          <literal>services.prometheus.exporters.unpoller</literal>.
+        </para>
+      </listitem>
     </itemizedlist>
   </section>
   <section xml:id="sec-release-23.05-notable-changes">
diff --git a/nixos/doc/manual/release-notes/rl-2305.section.md b/nixos/doc/manual/release-notes/rl-2305.section.md
index 3cbf4621a787..71c0ce00decd 100644
--- a/nixos/doc/manual/release-notes/rl-2305.section.md
+++ b/nixos/doc/manual/release-notes/rl-2305.section.md
@@ -29,6 +29,8 @@ In addition to numerous new and upgraded packages, this release has the followin
 
 - The EC2 image module previously detected and activated swap-formatted instance store devices and partitions in stage-1 (initramfs). This behaviour has been removed. Users relying on this should provide their own implementation.
 
+- `services.prometheus.exporters.unifi-poller` has been renamed to `services.prometheus.exporters.unpoller`.
+
 ## Other Notable Changes {#sec-release-23.05-notable-changes}
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index bc5f6f1d76cd..c35b553109cc 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -722,7 +722,7 @@
   ./services/monitoring/thanos.nix
   ./services/monitoring/tremor-rs.nix
   ./services/monitoring/tuptime.nix
-  ./services/monitoring/unifi-poller.nix
+  ./services/monitoring/unpoller.nix
   ./services/monitoring/ups.nix
   ./services/monitoring/uptime.nix
   ./services/monitoring/vmagent.nix
diff --git a/nixos/modules/services/monitoring/prometheus/exporters.nix b/nixos/modules/services/monitoring/prometheus/exporters.nix
index 8826d80a70c7..66804723ca00 100644
--- a/nixos/modules/services/monitoring/prometheus/exporters.nix
+++ b/nixos/modules/services/monitoring/prometheus/exporters.nix
@@ -72,7 +72,7 @@ let
     "tor"
     "unbound"
     "unifi"
-    "unifi-poller"
+    "unpoller"
     "v2ray"
     "varnish"
     "wireguard"
diff --git a/nixos/modules/services/monitoring/prometheus/exporters/unifi-poller.nix b/nixos/modules/services/monitoring/prometheus/exporters/unifi-poller.nix
deleted file mode 100644
index 35de31df88e6..000000000000
--- a/nixos/modules/services/monitoring/prometheus/exporters/unifi-poller.nix
+++ /dev/null
@@ -1,37 +0,0 @@
-{ config, lib, pkgs, options }:
-
-with lib;
-
-let
-  cfg = config.services.prometheus.exporters.unifi-poller;
-
-  configFile = pkgs.writeText "prometheus-unifi-poller-exporter.json" (generators.toJSON {} {
-    poller = { inherit (cfg.log) debug quiet; };
-    unifi = { inherit (cfg) controllers; };
-    influxdb.disable = true;
-    datadog.disable = true; # workaround for https://github.com/unpoller/unpoller/issues/442
-    prometheus = {
-      http_listen = "${cfg.listenAddress}:${toString cfg.port}";
-      report_errors = cfg.log.prometheusErrors;
-    };
-    inherit (cfg) loki;
-  });
-
-in {
-  port = 9130;
-
-  extraOpts = {
-    inherit (options.services.unifi-poller.unifi) controllers;
-    inherit (options.services.unifi-poller) loki;
-    log = {
-      debug = mkEnableOption (lib.mdDoc "debug logging including line numbers, high resolution timestamps, per-device logs.");
-      quiet = mkEnableOption (lib.mdDoc "startup and error logs only.");
-      prometheusErrors = mkEnableOption (lib.mdDoc "emitting errors to prometheus.");
-    };
-  };
-
-  serviceOpts.serviceConfig = {
-    ExecStart = "${pkgs.unifi-poller}/bin/unpoller --config ${configFile}";
-    DynamicUser = false;
-  };
-}
diff --git a/nixos/modules/services/monitoring/prometheus/exporters/unpoller.nix b/nixos/modules/services/monitoring/prometheus/exporters/unpoller.nix
new file mode 100644
index 000000000000..5cd1e2c65e90
--- /dev/null
+++ b/nixos/modules/services/monitoring/prometheus/exporters/unpoller.nix
@@ -0,0 +1,37 @@
+{ config, lib, pkgs, options }:
+
+with lib;
+
+let
+  cfg = config.services.prometheus.exporters.unpoller;
+
+  configFile = pkgs.writeText "prometheus-unpoller-exporter.json" (generators.toJSON {} {
+    poller = { inherit (cfg.log) debug quiet; };
+    unifi = { inherit (cfg) controllers; };
+    influxdb.disable = true;
+    datadog.disable = true; # workaround for https://github.com/unpoller/unpoller/issues/442
+    prometheus = {
+      http_listen = "${cfg.listenAddress}:${toString cfg.port}";
+      report_errors = cfg.log.prometheusErrors;
+    };
+    inherit (cfg) loki;
+  });
+
+in {
+  port = 9130;
+
+  extraOpts = {
+    inherit (options.services.unpoller.unifi) controllers;
+    inherit (options.services.unpoller) loki;
+    log = {
+      debug = mkEnableOption (lib.mdDoc "debug logging including line numbers, high resolution timestamps, per-device logs.");
+      quiet = mkEnableOption (lib.mdDoc "startup and error logs only.");
+      prometheusErrors = mkEnableOption (lib.mdDoc "emitting errors to prometheus.");
+    };
+  };
+
+  serviceOpts.serviceConfig = {
+    ExecStart = "${pkgs.unpoller}/bin/unpoller --config ${configFile}";
+    DynamicUser = false;
+  };
+}
diff --git a/nixos/modules/services/monitoring/unifi-poller.nix b/nixos/modules/services/monitoring/unifi-poller.nix
deleted file mode 100644
index b30e28a3ecc9..000000000000
--- a/nixos/modules/services/monitoring/unifi-poller.nix
+++ /dev/null
@@ -1,318 +0,0 @@
-{ config, lib, pkgs, ... }:
-
-with lib;
-
-let
-  cfg = config.services.unifi-poller;
-
-  configFile = pkgs.writeText "unifi-poller.json" (generators.toJSON {} {
-    inherit (cfg) poller influxdb loki prometheus unifi;
-  });
-
-in {
-  options.services.unifi-poller = {
-    enable = mkEnableOption (lib.mdDoc "unifi-poller");
-
-    poller = {
-      debug = mkOption {
-        type = types.bool;
-        default = false;
-        description = lib.mdDoc ''
-          Turns on line numbers, microsecond logging, and a per-device log.
-          This may be noisy if you have a lot of devices. It adds one line per device.
-        '';
-      };
-      quiet = mkOption {
-        type = types.bool;
-        default = false;
-        description = lib.mdDoc ''
-          Turns off per-interval logs. Only startup and error logs will be emitted.
-        '';
-      };
-      plugins = mkOption {
-        type = with types; listOf str;
-        default = [];
-        description = lib.mdDoc ''
-          Load additional plugins.
-        '';
-      };
-    };
-
-    prometheus = {
-      disable = mkOption {
-        type = types.bool;
-        default = false;
-        description = lib.mdDoc ''
-          Whether to disable the prometheus ouput plugin.
-        '';
-      };
-      http_listen = mkOption {
-        type = types.str;
-        default = "[::]:9130";
-        description = lib.mdDoc ''
-          Bind the prometheus exporter to this IP or hostname.
-        '';
-      };
-      report_errors = mkOption {
-        type = types.bool;
-        default = false;
-        description = lib.mdDoc ''
-          Whether to report errors.
-        '';
-      };
-    };
-
-    influxdb = {
-      disable = mkOption {
-        type = types.bool;
-        default = false;
-        description = lib.mdDoc ''
-          Whether to disable the influxdb ouput plugin.
-        '';
-      };
-      url = mkOption {
-        type = types.str;
-        default = "http://127.0.0.1:8086";
-        description = lib.mdDoc ''
-          URL of the influxdb host.
-        '';
-      };
-      user = mkOption {
-        type = types.str;
-        default = "unifipoller";
-        description = lib.mdDoc ''
-          Username for the influxdb.
-        '';
-      };
-      pass = mkOption {
-        type = types.path;
-        default = pkgs.writeText "unifi-poller-influxdb-default.password" "unifipoller";
-        defaultText = literalExpression "unifi-poller-influxdb-default.password";
-        description = lib.mdDoc ''
-          Path of a file containing the password for influxdb.
-          This file needs to be readable by the unifi-poller user.
-        '';
-        apply = v: "file://${v}";
-      };
-      db = mkOption {
-        type = types.str;
-        default = "unifi";
-        description = lib.mdDoc ''
-          Database name. Database should exist.
-        '';
-      };
-      verify_ssl = mkOption {
-        type = types.bool;
-        default = true;
-        description = lib.mdDoc ''
-          Verify the influxdb's certificate.
-        '';
-      };
-      interval = mkOption {
-        type = types.str;
-        default = "30s";
-        description = lib.mdDoc ''
-          Setting this lower than the Unifi controller's refresh
-          interval may lead to zeroes in your database.
-        '';
-      };
-    };
-
-    loki = {
-      url = mkOption {
-        type = types.str;
-        default = "";
-        description = lib.mdDoc ''
-          URL of the Loki host.
-        '';
-      };
-      user = mkOption {
-        type = types.str;
-        default = "";
-        description = lib.mdDoc ''
-          Username for Loki.
-        '';
-      };
-      pass = mkOption {
-        type = types.path;
-        default = pkgs.writeText "unifi-poller-loki-default.password" "";
-        defaultText = "unifi-poller-influxdb-default.password";
-        description = lib.mdDoc ''
-          Path of a file containing the password for Loki.
-          This file needs to be readable by the unifi-poller user.
-        '';
-        apply = v: "file://${v}";
-      };
-      verify_ssl = mkOption {
-        type = types.bool;
-        default = false;
-        description = lib.mdDoc ''
-          Verify Loki's certificate.
-        '';
-      };
-      tenant_id = mkOption {
-        type = types.str;
-        default = "";
-        description = lib.mdDoc ''
-          Tenant ID to use in Loki.
-        '';
-      };
-      interval = mkOption {
-        type = types.str;
-        default = "2m";
-        description = lib.mdDoc ''
-          How often the events are polled and pushed to Loki.
-        '';
-      };
-      timeout = mkOption {
-        type = types.str;
-        default = "10s";
-        description = lib.mdDoc ''
-          Should be increased in case of timeout errors.
-        '';
-      };
-    };
-
-    unifi = let
-      controllerOptions = {
-        user = mkOption {
-          type = types.str;
-          default = "unifi";
-          description = lib.mdDoc ''
-            Unifi service user name.
-          '';
-        };
-        pass = mkOption {
-          type = types.path;
-          default = pkgs.writeText "unifi-poller-unifi-default.password" "unifi";
-          defaultText = literalExpression "unifi-poller-unifi-default.password";
-          description = lib.mdDoc ''
-            Path of a file containing the password for the unifi service user.
-            This file needs to be readable by the unifi-poller user.
-          '';
-          apply = v: "file://${v}";
-        };
-        url = mkOption {
-          type = types.str;
-          default = "https://unifi:8443";
-          description = lib.mdDoc ''
-            URL of the Unifi controller.
-          '';
-        };
-        sites = mkOption {
-          type = with types; either (enum [ "default" "all" ]) (listOf str);
-          default = "all";
-          description = lib.mdDoc ''
-            List of site names for which statistics should be exported.
-            Or the string "default" for the default site or the string "all" for all sites.
-          '';
-          apply = toList;
-        };
-        save_ids = mkOption {
-          type = types.bool;
-          default = false;
-          description = lib.mdDoc ''
-            Collect and save data from the intrusion detection system to influxdb and Loki.
-          '';
-        };
-        save_events = mkOption {
-          type = types.bool;
-          default = false;
-          description = lib.mdDoc ''
-            Collect and save data from UniFi events to influxdb and Loki.
-          '';
-        };
-        save_alarms = mkOption {
-          type = types.bool;
-          default = false;
-          description = lib.mdDoc ''
-            Collect and save data from UniFi alarms to influxdb and Loki.
-          '';
-        };
-        save_anomalies = mkOption {
-          type = types.bool;
-          default = false;
-          description = lib.mdDoc ''
-            Collect and save data from UniFi anomalies to influxdb and Loki.
-          '';
-        };
-        save_dpi = mkOption {
-          type = types.bool;
-          default = false;
-          description = lib.mdDoc ''
-            Collect and save data from deep packet inspection.
-            Adds around 150 data points and impacts performance.
-          '';
-        };
-        save_sites = mkOption {
-          type = types.bool;
-          default = true;
-          description = lib.mdDoc ''
-            Collect and save site data.
-          '';
-        };
-        hash_pii = mkOption {
-          type = types.bool;
-          default = false;
-          description = lib.mdDoc ''
-            Hash, with md5, client names and MAC addresses. This attempts
-            to protect personally identifiable information.
-          '';
-        };
-        verify_ssl = mkOption {
-          type = types.bool;
-          default = true;
-          description = lib.mdDoc ''
-            Verify the Unifi controller's certificate.
-          '';
-        };
-      };
-
-    in {
-      dynamic = mkOption {
-        type = types.bool;
-        default = false;
-        description = lib.mdDoc ''
-          Let prometheus select which controller to poll when scraping.
-          Use with default credentials. See unifi-poller wiki for more.
-        '';
-      };
-
-      defaults = controllerOptions;
-
-      controllers = mkOption {
-        type = with types; listOf (submodule { options = controllerOptions; });
-        default = [];
-        description = lib.mdDoc ''
-          List of Unifi controllers to poll. Use defaults if empty.
-        '';
-        apply = map (flip removeAttrs [ "_module" ]);
-      };
-    };
-  };
-
-  config = mkIf cfg.enable {
-    users.groups.unifi-poller = { };
-    users.users.unifi-poller = {
-      description = "unifi-poller Service User";
-      group = "unifi-poller";
-      isSystemUser = true;
-    };
-
-    systemd.services.unifi-poller = {
-      wantedBy = [ "multi-user.target" ];
-      after = [ "network.target" ];
-      serviceConfig = {
-        ExecStart = "${pkgs.unifi-poller}/bin/unifi-poller --config ${configFile}";
-        Restart = "always";
-        PrivateTmp = true;
-        ProtectHome = true;
-        ProtectSystem = "full";
-        DevicePolicy = "closed";
-        NoNewPrivileges = true;
-        User = "unifi-poller";
-        WorkingDirectory = "/tmp";
-      };
-    };
-  };
-}
diff --git a/nixos/modules/services/monitoring/unpoller.nix b/nixos/modules/services/monitoring/unpoller.nix
new file mode 100644
index 000000000000..8cd0eeec857c
--- /dev/null
+++ b/nixos/modules/services/monitoring/unpoller.nix
@@ -0,0 +1,318 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+  cfg = config.services.unpoller;
+
+  configFile = pkgs.writeText "unpoller.json" (generators.toJSON {} {
+    inherit (cfg) poller influxdb loki prometheus unifi;
+  });
+
+in {
+  options.services.unpoller = {
+    enable = mkEnableOption (lib.mdDoc "unpoller");
+
+    poller = {
+      debug = mkOption {
+        type = types.bool;
+        default = false;
+        description = lib.mdDoc ''
+          Turns on line numbers, microsecond logging, and a per-device log.
+          This may be noisy if you have a lot of devices. It adds one line per device.
+        '';
+      };
+      quiet = mkOption {
+        type = types.bool;
+        default = false;
+        description = lib.mdDoc ''
+          Turns off per-interval logs. Only startup and error logs will be emitted.
+        '';
+      };
+      plugins = mkOption {
+        type = with types; listOf str;
+        default = [];
+        description = lib.mdDoc ''
+          Load additional plugins.
+        '';
+      };
+    };
+
+    prometheus = {
+      disable = mkOption {
+        type = types.bool;
+        default = false;
+        description = lib.mdDoc ''
+          Whether to disable the prometheus ouput plugin.
+        '';
+      };
+      http_listen = mkOption {
+        type = types.str;
+        default = "[::]:9130";
+        description = lib.mdDoc ''
+          Bind the prometheus exporter to this IP or hostname.
+        '';
+      };
+      report_errors = mkOption {
+        type = types.bool;
+        default = false;
+        description = lib.mdDoc ''
+          Whether to report errors.
+        '';
+      };
+    };
+
+    influxdb = {
+      disable = mkOption {
+        type = types.bool;
+        default = false;
+        description = lib.mdDoc ''
+          Whether to disable the influxdb ouput plugin.
+        '';
+      };
+      url = mkOption {
+        type = types.str;
+        default = "http://127.0.0.1:8086";
+        description = lib.mdDoc ''
+          URL of the influxdb host.
+        '';
+      };
+      user = mkOption {
+        type = types.str;
+        default = "unifipoller";
+        description = lib.mdDoc ''
+          Username for the influxdb.
+        '';
+      };
+      pass = mkOption {
+        type = types.path;
+        default = pkgs.writeText "unpoller-influxdb-default.password" "unifipoller";
+        defaultText = literalExpression "unpoller-influxdb-default.password";
+        description = lib.mdDoc ''
+          Path of a file containing the password for influxdb.
+          This file needs to be readable by the unpoller user.
+        '';
+        apply = v: "file://${v}";
+      };
+      db = mkOption {
+        type = types.str;
+        default = "unifi";
+        description = lib.mdDoc ''
+          Database name. Database should exist.
+        '';
+      };
+      verify_ssl = mkOption {
+        type = types.bool;
+        default = true;
+        description = lib.mdDoc ''
+          Verify the influxdb's certificate.
+        '';
+      };
+      interval = mkOption {
+        type = types.str;
+        default = "30s";
+        description = lib.mdDoc ''
+          Setting this lower than the Unifi controller's refresh
+          interval may lead to zeroes in your database.
+        '';
+      };
+    };
+
+    loki = {
+      url = mkOption {
+        type = types.str;
+        default = "";
+        description = lib.mdDoc ''
+          URL of the Loki host.
+        '';
+      };
+      user = mkOption {
+        type = types.str;
+        default = "";
+        description = lib.mdDoc ''
+          Username for Loki.
+        '';
+      };
+      pass = mkOption {
+        type = types.path;
+        default = pkgs.writeText "unpoller-loki-default.password" "";
+        defaultText = "unpoller-influxdb-default.password";
+        description = lib.mdDoc ''
+          Path of a file containing the password for Loki.
+          This file needs to be readable by the unpoller user.
+        '';
+        apply = v: "file://${v}";
+      };
+      verify_ssl = mkOption {
+        type = types.bool;
+        default = false;
+        description = lib.mdDoc ''
+          Verify Loki's certificate.
+        '';
+      };
+      tenant_id = mkOption {
+        type = types.str;
+        default = "";
+        description = lib.mdDoc ''
+          Tenant ID to use in Loki.
+        '';
+      };
+      interval = mkOption {
+        type = types.str;
+        default = "2m";
+        description = lib.mdDoc ''
+          How often the events are polled and pushed to Loki.
+        '';
+      };
+      timeout = mkOption {
+        type = types.str;
+        default = "10s";
+        description = lib.mdDoc ''
+          Should be increased in case of timeout errors.
+        '';
+      };
+    };
+
+    unifi = let
+      controllerOptions = {
+        user = mkOption {
+          type = types.str;
+          default = "unifi";
+          description = lib.mdDoc ''
+            Unifi service user name.
+          '';
+        };
+        pass = mkOption {
+          type = types.path;
+          default = pkgs.writeText "unpoller-unifi-default.password" "unifi";
+          defaultText = literalExpression "unpoller-unifi-default.password";
+          description = lib.mdDoc ''
+            Path of a file containing the password for the unifi service user.
+            This file needs to be readable by the unpoller user.
+          '';
+          apply = v: "file://${v}";
+        };
+        url = mkOption {
+          type = types.str;
+          default = "https://unifi:8443";
+          description = lib.mdDoc ''
+            URL of the Unifi controller.
+          '';
+        };
+        sites = mkOption {
+          type = with types; either (enum [ "default" "all" ]) (listOf str);
+          default = "all";
+          description = lib.mdDoc ''
+            List of site names for which statistics should be exported.
+            Or the string "default" for the default site or the string "all" for all sites.
+          '';
+          apply = toList;
+        };
+        save_ids = mkOption {
+          type = types.bool;
+          default = false;
+          description = lib.mdDoc ''
+            Collect and save data from the intrusion detection system to influxdb and Loki.
+          '';
+        };
+        save_events = mkOption {
+          type = types.bool;
+          default = false;
+          description = lib.mdDoc ''
+            Collect and save data from UniFi events to influxdb and Loki.
+          '';
+        };
+        save_alarms = mkOption {
+          type = types.bool;
+          default = false;
+          description = lib.mdDoc ''
+            Collect and save data from UniFi alarms to influxdb and Loki.
+          '';
+        };
+        save_anomalies = mkOption {
+          type = types.bool;
+          default = false;
+          description = lib.mdDoc ''
+            Collect and save data from UniFi anomalies to influxdb and Loki.
+          '';
+        };
+        save_dpi = mkOption {
+          type = types.bool;
+          default = false;
+          description = lib.mdDoc ''
+            Collect and save data from deep packet inspection.
+            Adds around 150 data points and impacts performance.
+          '';
+        };
+        save_sites = mkOption {
+          type = types.bool;
+          default = true;
+          description = lib.mdDoc ''
+            Collect and save site data.
+          '';
+        };
+        hash_pii = mkOption {
+          type = types.bool;
+          default = false;
+          description = lib.mdDoc ''
+            Hash, with md5, client names and MAC addresses. This attempts
+            to protect personally identifiable information.
+          '';
+        };
+        verify_ssl = mkOption {
+          type = types.bool;
+          default = true;
+          description = lib.mdDoc ''
+            Verify the Unifi controller's certificate.
+          '';
+        };
+      };
+
+    in {
+      dynamic = mkOption {
+        type = types.bool;
+        default = false;
+        description = lib.mdDoc ''
+          Let prometheus select which controller to poll when scraping.
+          Use with default credentials. See unpoller wiki for more.
+        '';
+      };
+
+      defaults = controllerOptions;
+
+      controllers = mkOption {
+        type = with types; listOf (submodule { options = controllerOptions; });
+        default = [];
+        description = lib.mdDoc ''
+          List of Unifi controllers to poll. Use defaults if empty.
+        '';
+        apply = map (flip removeAttrs [ "_module" ]);
+      };
+    };
+  };
+
+  config = mkIf cfg.enable {
+    users.groups.unpoller = { };
+    users.users.unpoller = {
+      description = "unpoller Service User";
+      group = "unpoller";
+      isSystemUser = true;
+    };
+
+    systemd.services.unpoller = {
+      wantedBy = [ "multi-user.target" ];
+      after = [ "network.target" ];
+      serviceConfig = {
+        ExecStart = "${pkgs.unpoller}/bin/unpoller --config ${configFile}";
+        Restart = "always";
+        PrivateTmp = true;
+        ProtectHome = true;
+        ProtectSystem = "full";
+        DevicePolicy = "closed";
+        NoNewPrivileges = true;
+        User = "unpoller";
+        WorkingDirectory = "/tmp";
+      };
+    };
+  };
+}
diff --git a/nixos/tests/prometheus-exporters.nix b/nixos/tests/prometheus-exporters.nix
index d91fc52f1cb4..cdf666378fa3 100644
--- a/nixos/tests/prometheus-exporters.nix
+++ b/nixos/tests/prometheus-exporters.nix
@@ -1244,15 +1244,15 @@ let
       '';
     };
 
-    unifi-poller = {
-      nodeName = "unifi_poller";
+    unpoller = {
+      nodeName = "unpoller";
       exporterConfig.enable = true;
       exporterConfig.controllers = [{ }];
       exporterTest = ''
-        wait_for_unit("prometheus-unifi-poller-exporter.service")
+        wait_for_unit("prometheus-unpoller-exporter.service")
         wait_for_open_port(9130)
         succeed(
-            "curl -sSf localhost:9130/metrics | grep 'unifipoller_build_info{.\\+} 1'"
+            "curl -sSf localhost:9130/metrics | grep 'unpoller_build_info{.\\+} 1'"
         )
       '';
     };
diff --git a/pkgs/servers/monitoring/unifi-poller/default.nix b/pkgs/servers/monitoring/unifi-poller/default.nix
deleted file mode 100644
index 857d90c54902..000000000000
--- a/pkgs/servers/monitoring/unifi-poller/default.nix
+++ /dev/null
@@ -1,34 +0,0 @@
-{ lib
-, buildGoModule
-, fetchFromGitHub
-}:
-
-buildGoModule rec {
-  pname = "unifi-poller";
-  version = "2.2.0";
-
-  src = fetchFromGitHub {
-    owner = "unifi-poller";
-    repo = "unifi-poller";
-    rev = "v${version}";
-    hash = "sha256-jPatTo+5nQ73AETXI88x/bma0wlY333DNvuyaYQTgz0=";
-  };
-
-  vendorHash = "sha256-Y4FcBLdVB3AjJOpP2CuoNVAIxaqlZxHI0yKzp7Wqpwc=";
-
-  ldflags = [
-    "-w" "-s"
-    "-X github.com/prometheus/common/version.Branch=master"
-    "-X github.com/prometheus/common/version.BuildDate=unknown"
-    "-X github.com/prometheus/common/version.Revision=${src.rev}"
-    "-X github.com/prometheus/common/version.Version=${version}-0"
-  ];
-
-  meta = with lib; {
-    description = "Collect ALL UniFi Controller, Site, Device & Client Data - Export to InfluxDB or Prometheus";
-    homepage = "https://github.com/unifi-poller/unifi-poller";
-    changelog = "https://github.com/unpoller/unpoller/releases/tag/v${version}";
-    license = licenses.mit;
-    maintainers = with maintainers; [ ];
-  };
-}
diff --git a/pkgs/servers/monitoring/unpoller/default.nix b/pkgs/servers/monitoring/unpoller/default.nix
new file mode 100644
index 000000000000..77a68d18ef82
--- /dev/null
+++ b/pkgs/servers/monitoring/unpoller/default.nix
@@ -0,0 +1,34 @@
+{ lib
+, buildGoModule
+, fetchFromGitHub
+}:
+
+buildGoModule rec {
+  pname = "unpoller";
+  version = "2.2.0";
+
+  src = fetchFromGitHub {
+    owner = "unpoller";
+    repo = "unpoller";
+    rev = "v${version}";
+    hash = "sha256-jPatTo+5nQ73AETXI88x/bma0wlY333DNvuyaYQTgz0=";
+  };
+
+  vendorHash = "sha256-Y4FcBLdVB3AjJOpP2CuoNVAIxaqlZxHI0yKzp7Wqpwc=";
+
+  ldflags = [
+    "-w" "-s"
+    "-X github.com/prometheus/common/version.Branch=master"
+    "-X github.com/prometheus/common/version.BuildDate=unknown"
+    "-X github.com/prometheus/common/version.Revision=${src.rev}"
+    "-X github.com/prometheus/common/version.Version=${version}-0"
+  ];
+
+  meta = with lib; {
+    description = "Collect ALL UniFi Controller, Site, Device & Client Data - Export to InfluxDB or Prometheus";
+    homepage = "https://github.com/unpoller/unpoller";
+    changelog = "https://github.com/unpoller/unpoller/releases/tag/v${version}";
+    license = licenses.mit;
+    maintainers = with maintainers; [ ];
+  };
+}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 65693df18a89..3ce0c2070612 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1216,7 +1216,7 @@ mapAliases ({
   prometheus-cups-exporter = throw "outdated and broken by design; removed by developer"; # Added 2021-03-16
   prometheus-dmarc-exporter = dmarc-metrics-exporter; # added 2022-05-31
   prometheus-mesos-exporter = throw "prometheus-mesos-exporter is deprecated and archived by upstream"; # Added 2022-04-05
-  prometheus-unifi-exporter = throw "prometheus-unifi-exporter is deprecated and archived by upstream, use unifi-poller instead"; # Added 2022-06-03
+  prometheus-unifi-exporter = throw "prometheus-unifi-exporter is deprecated and archived by upstream, use unpoller instead"; # Added 2022-06-03
   protobuf3_7 = throw "protobuf3_7 does not receive updates anymore and has been removed"; # Added 2022-10-03
   protobuf3_11 = throw "protobuf3_11 does not receive updates anymore and has been removed"; # Added 2022-09-28
   protonup = protonup-ng; # Added 2022-11-06
@@ -1515,6 +1515,7 @@ mapAliases ({
   ufraw = throw "ufraw is unmaintained and has been removed from nixpkgs. Its successor, nufraw, doesn't seem to be stable enough. Consider using Darktable for now"; # Added 2020-01-11
   ultrastardx-beta = throw "'ultrastardx-beta' has been renamed to/replaced by 'ultrastardx'"; # Converted to throw 2022-02-22
   unicorn-emu = unicorn; # Added 2020-10-29
+  unifi-poller = unpoller; # Added 2022-11-24
   unifiStable = unifi6; # Added 2020-12-28
   unity3d = throw "'unity3d' is unmaintained, has seen no updates in years and depends on deprecated GTK2"; # Added 2022-06-16
   untrunc = untrunc-anthwlock; # Added 2021-02-01
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index af09447094c1..a8329e1d1359 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -38073,7 +38073,7 @@ with pkgs;
     texlive = texlive.combined.scheme-medium;
   };
 
-  unifi-poller = callPackage ../servers/monitoring/unifi-poller {};
+  unpoller = callPackage ../servers/monitoring/unpoller {};
 
   fac-build = callPackage ../development/tools/build-managers/fac {
     inherit (darwin.apple_sdk.frameworks) CoreServices;
