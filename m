From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/grafana-agent: update example to merge with defaults
Date: Mon, 20 Jun 2022 04:18:38 +0000
Message-ID: <178298.patch.ea5467da29b6@nixpkgs.nixlore.dev>
In-Reply-To: <178298@nixpkgs.nixlore.dev>
References: <178298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178298/commits/ea5467da29b6c987e7e8ffd0c58d2da9cabcc9f9
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems defaults are not merged, so lib.mkMerge needs to be used.
---
 .../services/monitoring/grafana-agent.nix     | 77 ++++++++++---------
 1 file changed, 41 insertions(+), 36 deletions(-)

diff --git a/nixos/modules/services/monitoring/grafana-agent.nix b/nixos/modules/services/monitoring/grafana-agent.nix
index bbeda1846470..c359b8af8254 100644
--- a/nixos/modules/services/monitoring/grafana-agent.nix
+++ b/nixos/modules/services/monitoring/grafana-agent.nix
@@ -61,45 +61,50 @@ in
         };
       };
 
-      example = {
-        metrics.global.remote_write = [{
-          url = "\${METRICS_REMOTE_WRITE_URL}";
-          basic_auth.username = "\${METRICS_REMOTE_WRITE_USERNAME}";
-          basic_auth.password_file = "\${CREDENTIALS_DIRECTORY}/metrics_remote_write_password";
-        }];
-        logs.configs = [{
-          name = "default";
-          scrape_configs = [
-            {
-              job_name = "journal";
-              journal = {
-                max_age = "12h";
-                labels.job = "systemd-journal";
-              };
-              relabel_configs = [
-                {
-                  source_labels = [ "__journal__systemd_unit" ];
-                  target_label = "systemd_unit";
-                }
+      example = literalExpression ''
+        lib.mkMerge [
+          options.services.grafana-agent.settings.default
+          {
+            metrics.global.remote_write = [{
+              url = "\''${METRICS_REMOTE_WRITE_URL}";
+              basic_auth.username = "\''${METRICS_REMOTE_WRITE_USERNAME}";
+              basic_auth.password_file = "\''${CREDENTIALS_DIRECTORY}/metrics_remote_write_password";
+            }];
+            logs.configs = [{
+              name = "default";
+              scrape_configs = [
                 {
-                  source_labels = [ "__journal__hostname" ];
-                  target_label = "nodename";
-                }
-                {
-                  source_labels = [ "__journal_syslog_identifier" ];
-                  target_label = "syslog_identifier";
+                  job_name = "journal";
+                  journal = {
+                    max_age = "12h";
+                    labels.job = "systemd-journal";
+                  };
+                  relabel_configs = [
+                    {
+                      source_labels = [ "__journal__systemd_unit" ];
+                      target_label = "systemd_unit";
+                    }
+                    {
+                      source_labels = [ "__journal__hostname" ];
+                      target_label = "nodename";
+                    }
+                    {
+                      source_labels = [ "__journal_syslog_identifier" ];
+                      target_label = "syslog_identifier";
+                    }
+                  ];
                 }
               ];
-            }
-          ];
-          positions.filename = "\${STATE_DIRECTORY}/loki_positions.yaml";
-          clients = [{
-            url = "\${LOGS_REMOTE_WRITE_URL}";
-            basic_auth.username = "\${LOGS_REMOTE_WRITE_USERNAME}";
-            basic_auth.password_file = "\${CREDENTIALS_DIRECTORY}/logs_remote_write_password";
-          }];
-        }];
-      };
+              positions.filename = "\''${STATE_DIRECTORY}/loki_positions.yaml";
+              clients = [{
+                url = "\''${LOGS_REMOTE_WRITE_URL}";
+                basic_auth.username = "\''${LOGS_REMOTE_WRITE_USERNAME}";
+                basic_auth.password_file = "\''${CREDENTIALS_DIRECTORY}/logs_remote_write_password";
+              }];
+            }];
+          }
+        ]
+      '';
     };
   };
 
