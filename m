From: "Christian Schmid" <christian.schmid@bevuta.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/prometheus: add option to support 'alert_relabel_configs'
Date: Sat, 04 Sep 2021 09:35:39 +0000
Message-ID: <136672.patch.fe83bf45e7f9@nixpkgs.nixlore.dev>
In-Reply-To: <136672@nixpkgs.nixlore.dev>
References: <136672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136672/commits/fe83bf45e7f9172de7160b0808c4a91d9703e434
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../monitoring/prometheus/default.nix         | 19 ++++++++++++++++++-
 1 file changed, 18 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/monitoring/prometheus/default.nix b/nixos/modules/services/monitoring/prometheus/default.nix
index f20b8dde1abd..a9d7b5d13f0c 100644
--- a/nixos/modules/services/monitoring/prometheus/default.nix
+++ b/nixos/modules/services/monitoring/prometheus/default.nix
@@ -52,7 +52,8 @@ let
     remote_write = filterValidPrometheus cfg.remoteWrite;
     remote_read = filterValidPrometheus cfg.remoteRead;
     alerting = {
-      inherit (cfg) alertmanagers;
+      alertmanagers = cfg.alertmanagers;
+      alert_relabel_configs = cfg.alertRelabelConfigs;
     };
   };
 
@@ -1704,6 +1705,22 @@ in
       '';
     };
 
+    alertRelabelConfigs = mkOption {
+      type = types.listOf promTypes.relabel_config;
+      example = literalExpression ''
+        [ {
+          source_labels = [ "dc" ];
+          regex = "(.+)\d+";
+          target_label = "dc";
+        } ]
+      '';
+      default = [ ];
+      description = ''
+        List of alert relabel configurations.
+        See <link xlink:href="https://prometheus.io/docs/prometheus/latest/configuration/configuration/#alert_relabel_configs">the official documentation</link> for more information.
+      '';
+    };
+
     alertmanagerNotificationQueueCapacity = mkOption {
       type = types.int;
       default = 10000;
