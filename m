From: "KFears" <kfearsoff@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] nixos/grafana: write more efficient tests
Date: Sun, 18 Sep 2022 09:55:20 +0000
Message-ID: <191768.patch.5ea8f47014f9@nixpkgs.nixlore.dev>
In-Reply-To: <191768@nixpkgs.nixlore.dev>
References: <191768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191768/commits/5ea8f47014f9681c852214fe0281d771d00bac7e
X-GitHub-Login: KFearsoff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/grafana/basic.nix                 |   9 +-
 nixos/tests/grafana/default.nix               |   9 +-
 .../provision-contact-points/default.nix      |  76 ------
 .../provision-contact-points.yaml             |   9 -
 .../grafana/provision-dashboards/default.nix  |  92 -------
 .../provision-dashboards.yaml                 |   6 -
 .../provision-dashboards/test_dashboard.json  |  47 ----
 .../grafana/provision-datasources/default.nix |  95 --------
 .../provision-datasources.yaml                |   7 -
 .../provision-mute-timings/default.nix        |  71 ------
 .../provision-mute-timings.yaml               |   4 -
 nixos/tests/grafana/provision-notifiers.nix   |  63 -----
 .../grafana/provision-policies/default.nix    |  82 -------
 .../provision-contact-points.yaml             |   9 -
 .../provision-policies.yaml                   |   4 -
 .../tests/grafana/provision-rules/default.nix | 104 --------
 .../provision-rules/provision-rules.yaml      |  36 ---
 .../grafana/provision-templates/default.nix   |  72 ------
 .../provision-templates.yaml                  |   5 -
 .../grafana/provision/contact-points.yaml     |   9 +
 nixos/tests/grafana/provision/dashboards.yaml |   6 +
 .../tests/grafana/provision/datasources.yaml  |   7 +
 nixos/tests/grafana/provision/default.nix     | 225 ++++++++++++++++++
 .../tests/grafana/provision/mute-timings.yaml |   4 +
 nixos/tests/grafana/provision/policies.yaml   |   4 +
 nixos/tests/grafana/provision/rules.yaml      |  36 +++
 nixos/tests/grafana/provision/templates.yaml  |   5 +
 .../grafana/provision/test_dashboard.json     |  47 ++++
 28 files changed, 347 insertions(+), 796 deletions(-)
 delete mode 100644 nixos/tests/grafana/provision-contact-points/default.nix
 delete mode 100644 nixos/tests/grafana/provision-contact-points/provision-contact-points.yaml
 delete mode 100644 nixos/tests/grafana/provision-dashboards/default.nix
 delete mode 100644 nixos/tests/grafana/provision-dashboards/provision-dashboards.yaml
 delete mode 100644 nixos/tests/grafana/provision-dashboards/test_dashboard.json
 delete mode 100644 nixos/tests/grafana/provision-datasources/default.nix
 delete mode 100644 nixos/tests/grafana/provision-datasources/provision-datasources.yaml
 delete mode 100644 nixos/tests/grafana/provision-mute-timings/default.nix
 delete mode 100644 nixos/tests/grafana/provision-mute-timings/provision-mute-timings.yaml
 delete mode 100644 nixos/tests/grafana/provision-notifiers.nix
 delete mode 100644 nixos/tests/grafana/provision-policies/default.nix
 delete mode 100644 nixos/tests/grafana/provision-policies/provision-contact-points.yaml
 delete mode 100644 nixos/tests/grafana/provision-policies/provision-policies.yaml
 delete mode 100644 nixos/tests/grafana/provision-rules/default.nix
 delete mode 100644 nixos/tests/grafana/provision-rules/provision-rules.yaml
 delete mode 100644 nixos/tests/grafana/provision-templates/default.nix
 delete mode 100644 nixos/tests/grafana/provision-templates/provision-templates.yaml
 create mode 100644 nixos/tests/grafana/provision/contact-points.yaml
 create mode 100644 nixos/tests/grafana/provision/dashboards.yaml
 create mode 100644 nixos/tests/grafana/provision/datasources.yaml
 create mode 100644 nixos/tests/grafana/provision/default.nix
 create mode 100644 nixos/tests/grafana/provision/mute-timings.yaml
 create mode 100644 nixos/tests/grafana/provision/policies.yaml
 create mode 100644 nixos/tests/grafana/provision/rules.yaml
 create mode 100644 nixos/tests/grafana/provision/templates.yaml
 create mode 100644 nixos/tests/grafana/provision/test_dashboard.json

diff --git a/nixos/tests/grafana/basic.nix b/nixos/tests/grafana/basic.nix
index f674026b821e..2c0e2c2a57fc 100644
--- a/nixos/tests/grafana/basic.nix
+++ b/nixos/tests/grafana/basic.nix
@@ -19,6 +19,8 @@ let
   };
 
   extraNodeConfs = {
+    sqlite = {};
+
     declarativePlugins = {
       services.grafana.declarativePlugins = [ pkgs.grafanaPlugins.grafana-clock-panel ];
     };
@@ -54,12 +56,7 @@ let
     };
   };
 
-  nodes = builtins.listToAttrs (map (dbName:
-    nameValuePair dbName (mkMerge [
-    baseGrafanaConf
-    (extraNodeConfs.${dbName} or {})
-  ])) [ "sqlite" "declarativePlugins" "postgresql" "mysql" ]);
-
+  nodes = builtins.mapAttrs (_: val: mkMerge [ val baseGrafanaConf ]) extraNodeConfs;
 in {
   name = "grafana-basic";
 
diff --git a/nixos/tests/grafana/default.nix b/nixos/tests/grafana/default.nix
index d08cbb67ce85..9c2622571800 100644
--- a/nixos/tests/grafana/default.nix
+++ b/nixos/tests/grafana/default.nix
@@ -5,12 +5,5 @@
 
 {
   basic = import ./basic.nix { inherit system pkgs; };
-  provision-datasources = import ./provision-datasources { inherit system pkgs; };
-  provision-dashboards = import ./provision-dashboards { inherit system pkgs; };
-  provision-notifiers = import ./provision-notifiers.nix { inherit system pkgs; };
-  provision-rules = import ./provision-rules { inherit system pkgs; };
-  provision-contact-points = import ./provision-contact-points { inherit system pkgs; };
-  provision-policies = import ./provision-policies { inherit system pkgs; };
-  provision-templates = import ./provision-templates { inherit system pkgs; };
-  provision-mute-timings = import ./provision-mute-timings { inherit system pkgs; };
+  provision = import ./provision { inherit system pkgs; };
 }
diff --git a/nixos/tests/grafana/provision-contact-points/default.nix b/nixos/tests/grafana/provision-contact-points/default.nix
deleted file mode 100644
index 4e2bbfa91a68..000000000000
--- a/nixos/tests/grafana/provision-contact-points/default.nix
+++ /dev/null
@@ -1,76 +0,0 @@
-args@{ pkgs, ... }:
-
-(import ../../make-test-python.nix ({ lib, pkgs, ... }:
-
-let
-  inherit (lib) mkMerge nameValuePair maintainers;
-
-  baseGrafanaConf = {
-    services.grafana = {
-      enable = true;
-      addr = "localhost";
-      analytics.reporting.enable = false;
-      domain = "localhost";
-      security = {
-        adminUser = "testadmin";
-        adminPassword = "snakeoilpwd";
-      };
-      provision.enable = true;
-    };
-  };
-
-  extraNodeConfs = {
-    provisionContactPointsNix = {
-      services.grafana.provision = {
-        alerting.contactPoints.settings = {
-          contactPoints = [{
-            name = "Test Contact Point";
-            receivers = [{
-              uid = "test_contact_point";
-              type = "prometheus-alertmanager";
-              settings.url = "http://localhost:9000";
-            }];
-          }];
-        };
-      };
-    };
-
-    provisionContactPointsYaml = {
-      services.grafana.provision.alerting.contactPoints.path = ./provision-contact-points.yaml;
-    };
-  };
-
-  nodes = builtins.listToAttrs (map (provisionType:
-    nameValuePair provisionType (mkMerge [
-    baseGrafanaConf
-    (extraNodeConfs.${provisionType} or {})
-  ])) [ "provisionContactPointsNix" "provisionContactPointsYaml" ]);
-
-in {
-  name = "grafana-provision-contact-points";
-
-  meta = with maintainers; {
-    maintainers = [ kfears willibutz ];
-  };
-
-  inherit nodes;
-
-  testScript = ''
-    start_all()
-    with subtest("Successful contact point provision with Nix"):
-        provisionContactPointsNix.wait_for_unit("grafana.service")
-        provisionContactPointsNix.wait_for_open_port(3000)
-        provisionContactPointsNix.succeed(
-            "curl -sSfN -u testadmin:snakeoilpwd http://127.0.0.1:3000/api/v1/provisioning/contact-points | grep Test\ Contact\ Point"
-        )
-        provisionContactPointsNix.shutdown()
-
-    with subtest("Successful contact point provision with YAML"):
-        provisionContactPointsYaml.wait_for_unit("grafana.service")
-        provisionContactPointsYaml.wait_for_open_port(3000)
-        provisionContactPointsYaml.succeed(
-            "curl -sSfN -u testadmin:snakeoilpwd http://127.0.0.1:3000/api/v1/provisioning/contact-points | grep Test\ Contact\ Point"
-        )
-        provisionContactPointsYaml.shutdown()
-  '';
-})) args
diff --git a/nixos/tests/grafana/provision-contact-points/provision-contact-points.yaml b/nixos/tests/grafana/provision-contact-points/provision-contact-points.yaml
deleted file mode 100644
index 2a5f14e75e2d..000000000000
--- a/nixos/tests/grafana/provision-contact-points/provision-contact-points.yaml
+++ /dev/null
@@ -1,9 +0,0 @@
-apiVersion: 1
-
-contactPoints:
-  - name: "Test Contact Point"
-    receivers:
-      - uid: "test_contact_point"
-        type: prometheus-alertmanager
-        settings:
-          url: http://localhost:9000
diff --git a/nixos/tests/grafana/provision-dashboards/default.nix b/nixos/tests/grafana/provision-dashboards/default.nix
deleted file mode 100644
index a0c64c8810d3..000000000000
--- a/nixos/tests/grafana/provision-dashboards/default.nix
+++ /dev/null
@@ -1,92 +0,0 @@
-args@{ pkgs, ... }:
-
-(import ../../make-test-python.nix ({ lib, pkgs, ... }:
-
-let
-  inherit (lib) mkMerge nameValuePair maintainers;
-
-  baseGrafanaConf = {
-    services.grafana = {
-      enable = true;
-      addr = "localhost";
-      analytics.reporting.enable = false;
-      domain = "localhost";
-      security = {
-        adminUser = "testadmin";
-        adminPassword = "snakeoilpwd";
-      };
-      provision.enable = true;
-    };
-
-    systemd.tmpfiles.rules = [
-      "L /var/lib/grafana/dashboards/test.json 0700 grafana grafana - ${pkgs.writeText "test.json" (builtins.readFile ./test_dashboard.json)}"
-    ];
-  };
-
-  extraNodeConfs = {
-    provisionDashboardOld = {
-      services.grafana.provision = {
-        dashboards = [{ options.path = "/var/lib/grafana/dashboards"; }];
-      };
-    };
-
-    provisionDashboardNix = {
-      services.grafana.provision = {
-        dashboards.settings = {
-          apiVersion = 1;
-          providers = [{
-            name = "default";
-            options.path = "/var/lib/grafana/dashboards";
-          }];
-        };
-      };
-    };
-
-    provisionDashboardYaml = {
-      services.grafana.provision.dashboards.path = ./provision-dashboards.yaml;
-    };
-  };
-
-  nodes = builtins.listToAttrs (map (provisionType:
-    nameValuePair provisionType (mkMerge [
-    baseGrafanaConf
-    (extraNodeConfs.${provisionType} or {})
-  ])) [ "provisionDashboardOld" "provisionDashboardNix" "provisionDashboardYaml" ]);
-
-in {
-  name = "grafana-provision-dashboards";
-
-  meta = with maintainers; {
-    maintainers = [ kfears willibutz ];
-  };
-
-  inherit nodes;
-
-  testScript = ''
-    start_all()
-
-    with subtest("Successful dashboard provision with Nix (old format)"):
-        provisionDashboardOld.wait_for_unit("grafana.service")
-        provisionDashboardOld.wait_for_open_port(3000)
-        provisionDashboardOld.succeed(
-            "curl -sSfN -u testadmin:snakeoilpwd http://127.0.0.1:3000/api/dashboards/uid/test_dashboard | grep Test\ Dashboard"
-        )
-        provisionDashboardOld.shutdown()
-
-    with subtest("Successful dashboard provision with Nix (new format)"):
-        provisionDashboardNix.wait_for_unit("grafana.service")
-        provisionDashboardNix.wait_for_open_port(3000)
-        provisionDashboardNix.succeed(
-            "curl -sSfN -u testadmin:snakeoilpwd http://127.0.0.1:3000/api/dashboards/uid/test_dashboard | grep Test\ Dashboard"
-        )
-        provisionDashboardNix.shutdown()
-
-    with subtest("Successful dashboard provision with YAML"):
-        provisionDashboardYaml.wait_for_unit("grafana.service")
-        provisionDashboardYaml.wait_for_open_port(3000)
-        provisionDashboardYaml.succeed(
-            "curl -sSfN -u testadmin:snakeoilpwd http://127.0.0.1:3000/api/dashboards/uid/test_dashboard | grep Test\ Dashboard"
-        )
-        provisionDashboardYaml.shutdown()
-  '';
-})) args
diff --git a/nixos/tests/grafana/provision-dashboards/provision-dashboards.yaml b/nixos/tests/grafana/provision-dashboards/provision-dashboards.yaml
deleted file mode 100644
index dc83fe6b892d..000000000000
--- a/nixos/tests/grafana/provision-dashboards/provision-dashboards.yaml
+++ /dev/null
@@ -1,6 +0,0 @@
-apiVersion: 1
-
-providers:
-  - name: 'default'
-    options:
-      path: /var/lib/grafana/dashboards
diff --git a/nixos/tests/grafana/provision-dashboards/test_dashboard.json b/nixos/tests/grafana/provision-dashboards/test_dashboard.json
deleted file mode 100644
index 6e7a5b37f22b..000000000000
--- a/nixos/tests/grafana/provision-dashboards/test_dashboard.json
+++ /dev/null
@@ -1,47 +0,0 @@
-{
-  "annotations": {
-    "list": [
-      {
-        "builtIn": 1,
-        "datasource": {
-          "type": "grafana",
-          "uid": "-- Grafana --"
-        },
-        "enable": true,
-        "hide": true,
-        "iconColor": "rgba(0, 211, 255, 1)",
-        "name": "Annotations & Alerts",
-        "target": {
-          "limit": 100,
-          "matchAny": false,
-          "tags": [],
-          "type": "dashboard"
-        },
-        "type": "dashboard"
-      }
-    ]
-  },
-  "editable": true,
-  "fiscalYearStartMonth": 0,
-  "graphTooltip": 0,
-  "id": 28,
-  "links": [],
-  "liveNow": false,
-  "panels": [],
-  "schemaVersion": 37,
-  "style": "dark",
-  "tags": [],
-  "templating": {
-    "list": []
-  },
-  "time": {
-    "from": "now-6h",
-    "to": "now"
-  },
-  "timepicker": {},
-  "timezone": "",
-  "title": "Test Dashboard",
-  "uid": "test_dashboard",
-  "version": 1,
-  "weekStart": ""
-}
diff --git a/nixos/tests/grafana/provision-datasources/default.nix b/nixos/tests/grafana/provision-datasources/default.nix
deleted file mode 100644
index 83d5c5607838..000000000000
--- a/nixos/tests/grafana/provision-datasources/default.nix
+++ /dev/null
@@ -1,95 +0,0 @@
-args@{ pkgs, ... }:
-
-(import ../../make-test-python.nix ({ lib, pkgs, ... }:
-
-let
-  inherit (lib) mkMerge nameValuePair maintainers;
-
-  baseGrafanaConf = {
-    services.grafana = {
-      enable = true;
-      addr = "localhost";
-      analytics.reporting.enable = false;
-      domain = "localhost";
-      security = {
-        adminUser = "testadmin";
-        adminPassword = "snakeoilpwd";
-      };
-      provision.enable = true;
-    };
-  };
-
-  extraNodeConfs = {
-    provisionDatasourceOld = {
-      services.grafana.provision = {
-        datasources = [{
-          name = "Test Datasource";
-          type = "testdata";
-          access = "proxy";
-          uid = "test_datasource";
-        }];
-      };
-    };
-
-    provisionDatasourceNix = {
-      services.grafana.provision = {
-        datasources.settings = {
-          apiVersion = 1;
-          datasources = [{
-            name = "Test Datasource";
-            type = "testdata";
-            access = "proxy";
-            uid = "test_datasource";
-          }];
-        };
-      };
-    };
-
-    provisionDatasourceYaml = {
-      services.grafana.provision.datasources.path = ./provision-datasources.yaml;
-    };
-  };
-
-  nodes = builtins.listToAttrs (map (provisionType:
-    nameValuePair provisionType (mkMerge [
-    baseGrafanaConf
-    (extraNodeConfs.${provisionType} or {})
-  ])) [ "provisionDatasourceOld" "provisionDatasourceNix" "provisionDatasourceYaml" ]);
-
-in {
-  name = "grafana-provision-datasources";
-
-  meta = with maintainers; {
-    maintainers = [ kfears willibutz ];
-  };
-
-  inherit nodes;
-
-  testScript = ''
-    start_all()
-
-    with subtest("Successful datasource provision with Nix (old format)"):
-        provisionDatasourceOld.wait_for_unit("grafana.service")
-        provisionDatasourceOld.wait_for_open_port(3000)
-        provisionDatasourceOld.succeed(
-            "curl -sSfN -u testadmin:snakeoilpwd http://127.0.0.1:3000/api/datasources/uid/test_datasource | grep Test\ Datasource"
-        )
-        provisionDatasourceOld.shutdown()
-
-    with subtest("Successful datasource provision with Nix (new format)"):
-        provisionDatasourceNix.wait_for_unit("grafana.service")
-        provisionDatasourceNix.wait_for_open_port(3000)
-        provisionDatasourceNix.succeed(
-            "curl -sSfN -u testadmin:snakeoilpwd http://127.0.0.1:3000/api/datasources/uid/test_datasource | grep Test\ Datasource"
-        )
-        provisionDatasourceNix.shutdown()
-
-    with subtest("Successful datasource provision with YAML"):
-        provisionDatasourceYaml.wait_for_unit("grafana.service")
-        provisionDatasourceYaml.wait_for_open_port(3000)
-        provisionDatasourceYaml.succeed(
-            "curl -sSfN -u testadmin:snakeoilpwd http://127.0.0.1:3000/api/datasources/uid/test_datasource | grep Test\ Datasource"
-        )
-        provisionDatasourceYaml.shutdown()
-  '';
-})) args
diff --git a/nixos/tests/grafana/provision-datasources/provision-datasources.yaml b/nixos/tests/grafana/provision-datasources/provision-datasources.yaml
deleted file mode 100644
index ccf9481db7f3..000000000000
--- a/nixos/tests/grafana/provision-datasources/provision-datasources.yaml
+++ /dev/null
@@ -1,7 +0,0 @@
-apiVersion: 1
-
-datasources:
-  - name: 'Test Datasource'
-    type: 'testdata'
-    access: 'proxy'
-    uid: 'test_datasource'
diff --git a/nixos/tests/grafana/provision-mute-timings/default.nix b/nixos/tests/grafana/provision-mute-timings/default.nix
deleted file mode 100644
index 969dd7138b91..000000000000
--- a/nixos/tests/grafana/provision-mute-timings/default.nix
+++ /dev/null
@@ -1,71 +0,0 @@
-args@{ pkgs, ... }:
-
-(import ../../make-test-python.nix ({ lib, pkgs, ... }:
-
-let
-  inherit (lib) mkMerge nameValuePair maintainers;
-
-  baseGrafanaConf = {
-    services.grafana = {
-      enable = true;
-      addr = "localhost";
-      analytics.reporting.enable = false;
-      domain = "localhost";
-      security = {
-        adminUser = "testadmin";
-        adminPassword = "snakeoilpwd";
-      };
-      provision.enable = true;
-    };
-  };
-
-  extraNodeConfs = {
-    provisionMuteTimingsNix = {
-      services.grafana.provision = {
-        alerting.muteTimings.settings = {
-          muteTimes = [{
-            name = "Test Mute Timing";
-          }];
-        };
-      };
-    };
-
-    provisionMuteTimingsYaml = {
-      services.grafana.provision.alerting.muteTimings.path = ./provision-mute-timings.yaml;
-    };
-  };
-
-  nodes = builtins.listToAttrs (map (provisionType:
-    nameValuePair provisionType (mkMerge [
-    baseGrafanaConf
-    (extraNodeConfs.${provisionType} or {})
-  ])) [ "provisionMuteTimingsNix" "provisionMuteTimingsYaml" ]);
-
-in {
-  name = "grafana-provision-mute-timings";
-
-  meta = with maintainers; {
-    maintainers = [ kfears willibutz ];
-  };
-
-  inherit nodes;
-
-  testScript = ''
-    start_all()
-    with subtest("Successful mute timings provision with Nix"):
-        provisionMuteTimingsNix.wait_for_unit("grafana.service")
-        provisionMuteTimingsNix.wait_for_open_port(3000)
-        provisionMuteTimingsNix.succeed(
-            "curl -sSfN -u testadmin:snakeoilpwd http://127.0.0.1:3000/api/v1/provisioning/mute-timings | grep Test\ Mute\ Timing"
-        )
-        provisionMuteTimingsNix.shutdown()
-
-    with subtest("Successful mute timings provision with YAML"):
-        provisionMuteTimingsYaml.wait_for_unit("grafana.service")
-        provisionMuteTimingsYaml.wait_for_open_port(3000)
-        provisionMuteTimingsYaml.succeed(
-            "curl -sSfN -u testadmin:snakeoilpwd http://127.0.0.1:3000/api/v1/provisioning/mute-timings | grep Test\ Mute\ Timing"
-        )
-        provisionMuteTimingsYaml.shutdown()
-  '';
-})) args
diff --git a/nixos/tests/grafana/provision-mute-timings/provision-mute-timings.yaml b/nixos/tests/grafana/provision-mute-timings/provision-mute-timings.yaml
deleted file mode 100644
index 1f47f7c18f0c..000000000000
--- a/nixos/tests/grafana/provision-mute-timings/provision-mute-timings.yaml
+++ /dev/null
@@ -1,4 +0,0 @@
-apiVersion: 1
-
-muteTimes:
-  - name: "Test Mute Timing"
diff --git a/nixos/tests/grafana/provision-notifiers.nix b/nixos/tests/grafana/provision-notifiers.nix
deleted file mode 100644
index 2419a458c004..000000000000
--- a/nixos/tests/grafana/provision-notifiers.nix
+++ /dev/null
@@ -1,63 +0,0 @@
-args@{ pkgs, ... }:
-
-(import ../make-test-python.nix ({ lib, pkgs, ... }:
-
-let
-  inherit (lib) mkMerge nameValuePair maintainers;
-
-  baseGrafanaConf = {
-    services.grafana = {
-      enable = true;
-      addr = "localhost";
-      analytics.reporting.enable = false;
-      domain = "localhost";
-      security = {
-        adminUser = "testadmin";
-        adminPassword = "snakeoilpwd";
-      };
-      provision.enable = true;
-    };
-  };
-
-  extraNodeConfs = {
-    provisionNotifiers = {
-      services.grafana.provision = {
-        notifiers = [{
-          uid = "test_notifiers";
-          name = "Test Notifiers";
-          type = "email";
-          settings = {
-            singleEmail = true;
-            addresses = "test@test.com";
-          };
-        }];
-      };
-    };
-  };
-
-  nodes = builtins.listToAttrs (map (provisionType:
-    nameValuePair provisionType (mkMerge [
-    baseGrafanaConf
-    (extraNodeConfs.${provisionType} or {})
-  ])) [ "provisionNotifiers" ]);
-
-in {
-  name = "grafana-provision-notifiers";
-
-  meta = with maintainers; {
-    maintainers = [ kfears willibutz ];
-  };
-
-  inherit nodes;
-
-  testScript = ''
-    start_all()
-    with subtest("Successful notifiers provision with Nix"):
-        provisionNotifiers.wait_for_unit("grafana.service")
-        provisionNotifiers.wait_for_open_port(3000)
-        provisionNotifiers.succeed(
-            "curl -sSfN -u testadmin:snakeoilpwd http://127.0.0.1:3000/api/alert-notifications/uid/test_notifiers | grep Test\ Notifiers"
-        )
-        provisionNotifiers.shutdown()
-  '';
-})) args
diff --git a/nixos/tests/grafana/provision-policies/default.nix b/nixos/tests/grafana/provision-policies/default.nix
deleted file mode 100644
index 1dff6936e76c..000000000000
--- a/nixos/tests/grafana/provision-policies/default.nix
+++ /dev/null
@@ -1,82 +0,0 @@
-args@{ pkgs, ... }:
-
-(import ../../make-test-python.nix ({ lib, pkgs, ... }:
-
-let
-  inherit (lib) mkMerge nameValuePair maintainers;
-
-  baseGrafanaConf = {
-    services.grafana = {
-      enable = true;
-      addr = "localhost";
-      analytics.reporting.enable = false;
-      domain = "localhost";
-      security = {
-        adminUser = "testadmin";
-        adminPassword = "snakeoilpwd";
-      };
-      provision.enable = true;
-    };
-  };
-
-  extraNodeConfs = {
-    provisionPoliciesNix = {
-      services.grafana.provision = {
-        alerting.policies.settings = {
-          policies = [{
-            receiver = "Test Contact Point";
-          }];
-        };
-        alerting.contactPoints.settings = {
-          contactPoints = [{
-            name = "Test Contact Point";
-            receivers = [{
-              uid = "test_contact_point";
-              type = "prometheus-alertmanager";
-              settings.url = "http://localhost:9000";
-            }];
-          }];
-        };
-      };
-    };
-
-    provisionPoliciesYaml = {
-      services.grafana.provision.alerting.policies.path = ./provision-policies.yaml;
-      services.grafana.provision.alerting.contactPoints.path = ./provision-contact-points.yaml;
-    };
-  };
-
-  nodes = builtins.listToAttrs (map (provisionType:
-    nameValuePair provisionType (mkMerge [
-    baseGrafanaConf
-    (extraNodeConfs.${provisionType} or {})
-  ])) [ "provisionPoliciesNix" "provisionPoliciesYaml" ]);
-
-in {
-  name = "grafana-provision-policies";
-
-  meta = with maintainers; {
-    maintainers = [ kfears willibutz ];
-  };
-
-  inherit nodes;
-
-  testScript = ''
-    start_all()
-    with subtest("Successful policy provision with Nix"):
-        provisionPoliciesNix.wait_for_unit("grafana.service")
-        provisionPoliciesNix.wait_for_open_port(3000)
-        provisionPoliciesNix.succeed(
-            "curl -sSfN -u testadmin:snakeoilpwd http://127.0.0.1:3000/api/v1/provisioning/contact-points | grep Test\ Contact\ Point"
-        )
-        provisionPoliciesNix.shutdown()
-
-    with subtest("Successful policy provision with YAML"):
-        provisionPoliciesYaml.wait_for_unit("grafana.service")
-        provisionPoliciesYaml.wait_for_open_port(3000)
-        provisionPoliciesYaml.succeed(
-            "curl -sSfN -u testadmin:snakeoilpwd http://127.0.0.1:3000/api/v1/provisioning/contact-points | grep Test\ Contact\ Point"
-        )
-        provisionPoliciesYaml.shutdown()
-  '';
-})) args
diff --git a/nixos/tests/grafana/provision-policies/provision-contact-points.yaml b/nixos/tests/grafana/provision-policies/provision-contact-points.yaml
deleted file mode 100644
index 2a5f14e75e2d..000000000000
--- a/nixos/tests/grafana/provision-policies/provision-contact-points.yaml
+++ /dev/null
@@ -1,9 +0,0 @@
-apiVersion: 1
-
-contactPoints:
-  - name: "Test Contact Point"
-    receivers:
-      - uid: "test_contact_point"
-        type: prometheus-alertmanager
-        settings:
-          url: http://localhost:9000
diff --git a/nixos/tests/grafana/provision-policies/provision-policies.yaml b/nixos/tests/grafana/provision-policies/provision-policies.yaml
deleted file mode 100644
index eb31126c4ba5..000000000000
--- a/nixos/tests/grafana/provision-policies/provision-policies.yaml
+++ /dev/null
@@ -1,4 +0,0 @@
-apiVersion: 1
-
-policies:
-  - receiver: "Test Contact Point"
diff --git a/nixos/tests/grafana/provision-rules/default.nix b/nixos/tests/grafana/provision-rules/default.nix
deleted file mode 100644
index 63b716c5770d..000000000000
--- a/nixos/tests/grafana/provision-rules/default.nix
+++ /dev/null
@@ -1,104 +0,0 @@
-args@{ pkgs, ... }:
-
-(import ../../make-test-python.nix ({ lib, pkgs, ... }:
-
-let
-  inherit (lib) mkMerge nameValuePair maintainers;
-
-  baseGrafanaConf = {
-    services.grafana = {
-      enable = true;
-      addr = "localhost";
-      analytics.reporting.enable = false;
-      domain = "localhost";
-      security = {
-        adminUser = "testadmin";
-        adminPassword = "snakeoilpwd";
-      };
-      provision.enable = true;
-    };
-  };
-
-  extraNodeConfs = {
-    provisionRulesNix = {
-      services.grafana.provision = {
-        alerting.rules.settings = {
-          groups = [{
-            name = "test_rule_group";
-            folder = "test_folder";
-            interval = "60s";
-            rules = [{
-              uid = "test_rule";
-              title = "Test Rule";
-              condition = "A";
-              data = [{
-                refId = "A";
-                datasourceUid = "-100";
-                model = {
-                  conditions = [{
-                    evaluator = {
-                      params = [ 3 ];
-                      type = "git";
-                    };
-                    operator.type = "and";
-                    query.params = [ "A" ];
-                    reducer.type = "last";
-                    type = "query";
-                  }];
-                  datasource = {
-                    type = "__expr__";
-                    uid = "-100";
-                  };
-                  expression = "1==0";
-                  intervalMs = 1000;
-                  maxDataPoints = 43200;
-                  refId = "A";
-                  type = "math";
-                };
-              }];
-              for = "60s";
-            }];
-          }];
-        };
-      };
-    };
-
-    provisionRulesYaml = {
-      services.grafana.provision.alerting.rules.path = ./provision-rules.yaml;
-    };
-  };
-
-  nodes = builtins.listToAttrs (map (provisionType:
-    nameValuePair provisionType (mkMerge [
-    baseGrafanaConf
-    (extraNodeConfs.${provisionType} or {})
-  ])) [ "provisionRulesNix" "provisionRulesYaml" ]);
-
-in {
-  name = "grafana-provision-rules";
-
-  meta = with maintainers; {
-    maintainers = [ kfears willibutz ];
-  };
-
-  inherit nodes;
-
-  testScript = ''
-    start_all()
-    with subtest("Successful rule provision with Nix"):
-        provisionRulesNix.wait_for_unit("grafana.service")
-        provisionRulesNix.wait_for_open_port(3000)
-        provisionRulesNix.succeed(
-            "curl -sSfN -u testadmin:snakeoilpwd http://127.0.0.1:3000/api/v1/provisioning/alert-rules/test_rule | grep Test\ Rule"
-        )
-        provisionRulesNix.shutdown()
-
-    with subtest("Successful rule provision with YAML"):
-        provisionRulesYaml.wait_for_unit("grafana.service")
-        provisionRulesYaml.wait_for_open_port(3000)
-        provisionRulesYaml.succeed(
-            "curl -sSfN -u testadmin:snakeoilpwd http://127.0.0.1:3000/api/v1/provisioning/alert-rules/test_rule | grep Test\ Rule"
-        )
-        provisionRulesYaml.shutdown()
-  '';
-})) args
diff --git a/nixos/tests/grafana/provision-rules/provision-rules.yaml b/nixos/tests/grafana/provision-rules/provision-rules.yaml
deleted file mode 100644
index 946539c8cb69..000000000000
--- a/nixos/tests/grafana/provision-rules/provision-rules.yaml
+++ /dev/null
@@ -1,36 +0,0 @@
-apiVersion: 1
-
-groups:
-  - name: "test_rule_group"
-    folder: "test_group"
-    interval: 60s
-    rules:
-      - uid: "test_rule"
-        title: "Test Rule"
-        condition: A
-        data:
-          - refId: A
-            datasourceUid: '-100'
-            model:
-              conditions:
-                - evaluator:
-                    params:
-                      - 3
-                    type: gt
-                  operator:
-                    type: and
-                  query:
-                    params:
-                      - A
-                  reducer:
-                    type: last
-                  type: query
-              datasource:
-                type: __expr__
-                uid: '-100'
-              expression: 1==0
-              intervalMs: 1000
-              maxDataPoints: 43200
-              refId: A
-              type: math
-        for: 60s
diff --git a/nixos/tests/grafana/provision-templates/default.nix b/nixos/tests/grafana/provision-templates/default.nix
deleted file mode 100644
index 82ca959e03f7..000000000000
--- a/nixos/tests/grafana/provision-templates/default.nix
+++ /dev/null
@@ -1,72 +0,0 @@
-args@{ pkgs, ... }:
-
-(import ../../make-test-python.nix ({ lib, pkgs, ... }:
-
-let
-  inherit (lib) mkMerge nameValuePair maintainers;
-
-  baseGrafanaConf = {
-    services.grafana = {
-      enable = true;
-      addr = "localhost";
-      analytics.reporting.enable = false;
-      domain = "localhost";
-      security = {
-        adminUser = "testadmin";
-        adminPassword = "snakeoilpwd";
-      };
-      provision.enable = true;
-    };
-  };
-
-  extraNodeConfs = {
-    provisionTemplatesNix = {
-      services.grafana.provision = {
-        alerting.templates.settings = {
-          templates = [{
-            name = "Test Template";
-            template = "Test message";
-          }];
-        };
-      };
-    };
-
-    provisionTemplatesYaml = {
-      services.grafana.provision.alerting.templates.path = ./provision-templates.yaml;
-    };
-  };
-
-  nodes = builtins.listToAttrs (map (provisionType:
-    nameValuePair provisionType (mkMerge [
-    baseGrafanaConf
-    (extraNodeConfs.${provisionType} or {})
-  ])) [ "provisionTemplatesNix" "provisionTemplatesYaml" ]);
-
-in {
-  name = "grafana-provision-rules";
-
-  meta = with maintainers; {
-    maintainers = [ kfears willibutz ];
-  };
-
-  inherit nodes;
-
-  testScript = ''
-    start_all()
-    with subtest("Successful template provision with Nix"):
-        provisionTemplatesNix.wait_for_unit("grafana.service")
-        provisionTemplatesNix.wait_for_open_port(3000)
-        provisionTemplatesNix.succeed(
-            "curl -sSfN -u testadmin:snakeoilpwd http://127.0.0.1:3000/api/v1/provisioning/templates | grep Test\ Template"
-        )
-        provisionTemplatesNix.shutdown()
-
-    with subtest("Successful template provision with YAML"):
-        provisionTemplatesYaml.wait_for_unit("grafana.service")
-        provisionTemplatesYaml.wait_for_open_port(3000)
-        provisionTemplatesYaml.succeed(
-            "curl -sSfN -u testadmin:snakeoilpwd http://127.0.0.1:3000/api/v1/provisioning/templates | grep Test\ Template"
-        )
-        provisionTemplatesYaml.shutdown()
-  '';
-})) args
diff --git a/nixos/tests/grafana/provision-templates/provision-templates.yaml b/nixos/tests/grafana/provision-templates/provision-templates.yaml
deleted file mode 100644
index 09df247b3451..000000000000
--- a/nixos/tests/grafana/provision-templates/provision-templates.yaml
+++ /dev/null
@@ -1,5 +0,0 @@
-apiVersion: 1
-
-templates:
-  - name: "Test Template"
-    template: "Test message"
diff --git a/nixos/tests/grafana/provision/contact-points.yaml b/nixos/tests/grafana/provision/contact-points.yaml
new file mode 100644
index 000000000000..2a5f14e75e2d
--- /dev/null
+++ b/nixos/tests/grafana/provision/contact-points.yaml
@@ -0,0 +1,9 @@
+apiVersion: 1
+
+contactPoints:
+  - name: "Test Contact Point"
+    receivers:
+      - uid: "test_contact_point"
+        type: prometheus-alertmanager
+        settings:
+          url: http://localhost:9000
diff --git a/nixos/tests/grafana/provision/dashboards.yaml b/nixos/tests/grafana/provision/dashboards.yaml
new file mode 100644
index 000000000000..dc83fe6b892d
--- /dev/null
+++ b/nixos/tests/grafana/provision/dashboards.yaml
@@ -0,0 +1,6 @@
+apiVersion: 1
+
+providers:
+  - name: 'default'
+    options:
+      path: /var/lib/grafana/dashboards
diff --git a/nixos/tests/grafana/provision/datasources.yaml b/nixos/tests/grafana/provision/datasources.yaml
new file mode 100644
index 000000000000..ccf9481db7f3
--- /dev/null
+++ b/nixos/tests/grafana/provision/datasources.yaml
@@ -0,0 +1,7 @@
+apiVersion: 1
+
+datasources:
+  - name: 'Test Datasource'
+    type: 'testdata'
+    access: 'proxy'
+    uid: 'test_datasource'
diff --git a/nixos/tests/grafana/provision/default.nix b/nixos/tests/grafana/provision/default.nix
new file mode 100644
index 000000000000..b2b00002347e
--- /dev/null
+++ b/nixos/tests/grafana/provision/default.nix
@@ -0,0 +1,225 @@
+args@{ pkgs, ... }:
+
+(import ../../make-test-python.nix ({ lib, pkgs, ... }:
+
+let
+  inherit (lib) mkMerge nameValuePair maintainers;
+
+  baseGrafanaConf = {
+    services.grafana = {
+      enable = true;
+      addr = "localhost";
+      analytics.reporting.enable = false;
+      domain = "localhost";
+      security = {
+        adminUser = "testadmin";
+        adminPassword = "snakeoilpwd";
+      };
+      provision.enable = true;
+    };
+
+    systemd.tmpfiles.rules = [
+      "L /var/lib/grafana/dashboards/test.json 0700 grafana grafana - ${pkgs.writeText "test.json" (builtins.readFile ./test_dashboard.json)}"
+    ];
+  };
+
+  extraNodeConfs = {
+    provisionOld = {
+      services.grafana.provision = {
+        datasources = [{
+          name = "Test Datasource";
+          type = "testdata";
+          access = "proxy";
+          uid = "test_datasource";
+        }];
+
+        dashboards = [{ options.path = "/var/lib/grafana/dashboards"; }];
+
+        notifiers = [{
+          uid = "test_notifiers";
+          name = "Test Notifiers";
+          type = "email";
+          settings = {
+            singleEmail = true;
+            addresses = "test@test.com";
+          };
+        }];
+      };
+    };
+
+    provisionNix = {
+      services.grafana.provision = {
+        datasources.settings = {
+          apiVersion = 1;
+          datasources = [{
+            name = "Test Datasource";
+            type = "testdata";
+            access = "proxy";
+            uid = "test_datasource";
+          }];
+        };
+
+        dashboards.settings = {
+          apiVersion = 1;
+          providers = [{
+            name = "default";
+            options.path = "/var/lib/grafana/dashboards";
+          }];
+        };
+
+        alerting = {
+          rules.settings = {
+            groups = [{
+              name = "test_rule_group";
+              folder = "test_folder";
+              interval = "60s";
+              rules = [{
+                uid = "test_rule";
+                title = "Test Rule";
+                condition = "A";
+                data = [{
+                  refId = "A";
+                  datasourceUid = "-100";
+                  model = {
+                    conditions = [{
+                      evaluator = {
+                        params = [ 3 ];
+                        type = "git";
+                      };
+                      operator.type = "and";
+                      query.params = [ "A" ];
+                      reducer.type = "last";
+                      type = "query";
+                    }];
+                    datasource = {
+                      type = "__expr__";
+                      uid = "-100";
+                    };
+                    expression = "1==0";
+                    intervalMs = 1000;
+                    maxDataPoints = 43200;
+                    refId = "A";
+                    type = "math";
+                  };
+                }];
+                for = "60s";
+              }];
+            }];
+          };
+
+          contactPoints.settings = {
+            contactPoints = [{
+              name = "Test Contact Point";
+              receivers = [{
+                uid = "test_contact_point";
+                type = "prometheus-alertmanager";
+                settings.url = "http://localhost:9000";
+              }];
+            }];
+          };
+
+          policies.settings = {
+            policies = [{
+              receiver = "Test Contact Point";
+            }];
+          };
+
+          templates.settings = {
+            templates = [{
+              name = "Test Template";
+              template = "Test message";
+            }];
+          };
+
+          muteTimings.settings = {
+            muteTimes = [{
+              name = "Test Mute Timing";
+            }];
+          };
+        };
+      };
+    };
+
+    provisionYaml = {
+      services.grafana.provision = {
+        datasources.path = ./datasources.yaml;
+        dashboards.path = ./dashboards.yaml;
+        alerting = {
+          rules.path = ./rules.yaml;
+          contactPoints.path = ./contact-points.yaml;
+          policies.path = ./policies.yaml;
+          templates.path = ./templates.yaml;
+          muteTimings.path = ./mute-timings.yaml;
+        };
+      };
+    };
+  };
+
+  nodes = builtins.mapAttrs (_: val: mkMerge [ val baseGrafanaConf ]) extraNodeConfs;
+in {
+  name = "grafana-provision";
+
+  meta = with maintainers; {
+    maintainers = [ kfears willibutz ];
+  };
+
+  inherit nodes;
+
+  testScript = ''
+    start_all()
+
+    nodeOld = ("Nix (old format)", provisionOld)
+    nodeNix = ("Nix (new format)", provisionNix)
+    nodeYaml = ("Nix (YAML)", provisionYaml)
+
+    for nodeInfo in [nodeOld, nodeNix, nodeYaml]:
+        with subtest(f"Should start provision node: {nodeInfo[0]}"):
+            nodeInfo[1].wait_for_unit("grafana.service")
+            nodeInfo[1].wait_for_open_port(3000)
+
+        with subtest(f"Successful datasource provision with {nodeInfo[0]}"):
+            nodeInfo[1].succeed(
+                "curl -sSfN -u testadmin:snakeoilpwd http://127.0.0.1:3000/api/datasources/uid/test_datasource | grep Test\ Datasource"
+            )
+
+        with subtest(f"Successful dashboard provision with {nodeInfo[0]}"):
+            nodeInfo[1].succeed(
+                "curl -sSfN -u testadmin:snakeoilpwd http://127.0.0.1:3000/api/dashboards/uid/test_dashboard | grep Test\ Dashboard"
+            )
+
+
+
+    with subtest(f"Successful notifiers provision with {nodeOld[0]}"):
+        nodeOld[1].succeed(
+            "curl -sSfN -u testadmin:snakeoilpwd http://127.0.0.1:3000/api/alert-notifications/uid/test_notifiers | grep Test\ Notifiers"
+        )
+
+
+
+    for nodeInfo in [nodeNix, nodeYaml]:
+        with subtest(f"Successful rule provision with {nodeInfo[0]}"):
+            nodeInfo[1].succeed(
+                "curl -sSfN -u testadmin:snakeoilpwd http://127.0.0.1:3000/api/v1/provisioning/alert-rules/test_rule | grep Test\ Rule"
+            )
+
+        with subtest(f"Successful contact point provision with {nodeInfo[0]}"):
+            nodeInfo[1].succeed(
+                "curl -sSfN -u testadmin:snakeoilpwd http://127.0.0.1:3000/api/v1/provisioning/contact-points | grep Test\ Contact\ Point"
+            )
+
+        with subtest(f"Successful policy provision with {nodeInfo[0]}"):
+            nodeInfo[1].succeed(
+                "curl -sSfN -u testadmin:snakeoilpwd http://127.0.0.1:3000/api/v1/provisioning/policies | grep Test\ Contact\ Point"
+            )
+
+        with subtest(f"Successful template provision with {nodeInfo[0]}"):
+            nodeInfo[1].succeed(
+                "curl -sSfN -u testadmin:snakeoilpwd http://127.0.0.1:3000/api/v1/provisioning/templates | grep Test\ Template"
+            )
+
+        with subtest("Successful mute timings provision with {nodeInfo[0]}"):
+            nodeInfo[1].succeed(
+                "curl -sSfN -u testadmin:snakeoilpwd http://127.0.0.1:3000/api/v1/provisioning/mute-timings | grep Test\ Mute\ Timing"
+            )
+  '';
+})) args
diff --git a/nixos/tests/grafana/provision/mute-timings.yaml b/nixos/tests/grafana/provision/mute-timings.yaml
new file mode 100644
index 000000000000..1f47f7c18f0c
--- /dev/null
+++ b/nixos/tests/grafana/provision/mute-timings.yaml
@@ -0,0 +1,4 @@
+apiVersion: 1
+
+muteTimes:
+  - name: "Test Mute Timing"
diff --git a/nixos/tests/grafana/provision/policies.yaml b/nixos/tests/grafana/provision/policies.yaml
new file mode 100644
index 000000000000..eb31126c4ba5
--- /dev/null
+++ b/nixos/tests/grafana/provision/policies.yaml
@@ -0,0 +1,4 @@
+apiVersion: 1
+
+policies:
+  - receiver: "Test Contact Point"
diff --git a/nixos/tests/grafana/provision/rules.yaml b/nixos/tests/grafana/provision/rules.yaml
new file mode 100644
index 000000000000..946539c8cb69
--- /dev/null
+++ b/nixos/tests/grafana/provision/rules.yaml
@@ -0,0 +1,36 @@
+apiVersion: 1
+
+groups:
+  - name: "test_rule_group"
+    folder: "test_group"
+    interval: 60s
+    rules:
+      - uid: "test_rule"
+        title: "Test Rule"
+        condition: A
+        data:
+          - refId: A
+            datasourceUid: '-100'
+            model:
+              conditions:
+                - evaluator:
+                    params:
+                      - 3
+                    type: gt
+                  operator:
+                    type: and
+                  query:
+                    params:
+                      - A
+                  reducer:
+                    type: last
+                  type: query
+              datasource:
+                type: __expr__
+                uid: '-100'
+              expression: 1==0
+              intervalMs: 1000
+              maxDataPoints: 43200
+              refId: A
+              type: math
+        for: 60s
diff --git a/nixos/tests/grafana/provision/templates.yaml b/nixos/tests/grafana/provision/templates.yaml
new file mode 100644
index 000000000000..09df247b3451
--- /dev/null
+++ b/nixos/tests/grafana/provision/templates.yaml
@@ -0,0 +1,5 @@
+apiVersion: 1
+
+templates:
+  - name: "Test Template"
+    template: "Test message"
diff --git a/nixos/tests/grafana/provision/test_dashboard.json b/nixos/tests/grafana/provision/test_dashboard.json
new file mode 100644
index 000000000000..6e7a5b37f22b
--- /dev/null
+++ b/nixos/tests/grafana/provision/test_dashboard.json
@@ -0,0 +1,47 @@
+{
+  "annotations": {
+    "list": [
+      {
+        "builtIn": 1,
+        "datasource": {
+          "type": "grafana",
+          "uid": "-- Grafana --"
+        },
+        "enable": true,
+        "hide": true,
+        "iconColor": "rgba(0, 211, 255, 1)",
+        "name": "Annotations & Alerts",
+        "target": {
+          "limit": 100,
+          "matchAny": false,
+          "tags": [],
+          "type": "dashboard"
+        },
+        "type": "dashboard"
+      }
+    ]
+  },
+  "editable": true,
+  "fiscalYearStartMonth": 0,
+  "graphTooltip": 0,
+  "id": 28,
+  "links": [],
+  "liveNow": false,
+  "panels": [],
+  "schemaVersion": 37,
+  "style": "dark",
+  "tags": [],
+  "templating": {
+    "list": []
+  },
+  "time": {
+    "from": "now-6h",
+    "to": "now"
+  },
+  "timepicker": {},
+  "timezone": "",
+  "title": "Test Dashboard",
+  "uid": "test_dashboard",
+  "version": 1,
+  "weekStart": ""
+}
