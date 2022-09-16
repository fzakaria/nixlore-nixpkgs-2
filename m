From: =?utf-8?q?Jakub_Oko=C5=84ski?= <jakub@okonski.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/grafana: add deleteDatasources
Date: Fri, 16 Sep 2022 09:50:11 +0000
Message-ID: <191473.patch.d658babe8fa8@nixpkgs.nixlore.dev>
In-Reply-To: <191473@nixpkgs.nixlore.dev>
References: <191473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191473/commits/d658babe8fa8570e1a22dde51ad1373fa272b049
X-GitHub-Login: farnoy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/monitoring/grafana.nix | 22 +++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/nixos/modules/services/monitoring/grafana.nix b/nixos/modules/services/monitoring/grafana.nix
index fd3418b8f6bd..a4fa41b08fe9 100644
--- a/nixos/modules/services/monitoring/grafana.nix
+++ b/nixos/modules/services/monitoring/grafana.nix
@@ -74,6 +74,7 @@ let
 
   datasourceConfiguration = {
     apiVersion = 1;
+    deleteDatasources = cfg.provision.deleteDatasources;
     datasources = cfg.provision.datasources;
   };
 
@@ -196,6 +197,21 @@ let
     };
   };
 
+  # https://grafana.com/docs/grafana/latest/administration/provisioning/#data-sources
+  grafanaTypes.deleteDatasourceConfig = types.submodule {
+    options = {
+      name = mkOption {
+        type = types.str;
+        description = lib.mdDoc "Name of the datasource. Required.";
+      };
+      orgId = mkOption {
+        type = types.int;
+        default = 1;
+        description = lib.mdDoc "Org id. will default to orgId 1 if not specified.";
+      };
+    };
+  };
+
   # http://docs.grafana.org/administration/provisioning/#dashboards
   grafanaTypes.dashboardConfig = types.submodule {
     options = {
@@ -452,6 +468,12 @@ in {
         type = types.listOf grafanaTypes.datasourceConfig;
         apply = x: map _filter x;
       };
+      deleteDatasources = mkOption {
+        description = lib.mdDoc "Grafana deleteDatasources configuration.";
+        default = [];
+        type = types.listOf grafanaTypes.deleteDatasourceConfig;
+        apply = x: map _filter x;
+      };
       dashboards = mkOption {
         description = lib.mdDoc "Grafana dashboard configuration.";
         default = [];
