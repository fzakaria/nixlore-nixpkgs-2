From: "Sarah Brofeldt" <sarah@qtr.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/tests/prometheus: Test match groups
Date: Wed, 23 Jun 2021 11:26:48 +0000
Message-ID: <127889.patch.ca22dadac369@nixpkgs.nixlore.dev>
In-Reply-To: <127889@nixpkgs.nixlore.dev>
References: <127889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127889/commits/ca22dadac369dd80515226b3e33b8313f6f68274
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/prometheus.nix | 20 +++++++++++++++++++-
 1 file changed, 19 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/prometheus.nix b/nixos/tests/prometheus.nix
index 70ac78a4a468..510cae2130c4 100644
--- a/nixos/tests/prometheus.nix
+++ b/nixos/tests/prometheus.nix
@@ -30,6 +30,8 @@ let
     };
   };
 
+  testmatch = "match group test";
+
 in import ./make-test-python.nix {
   name = "prometheus";
 
@@ -59,6 +61,16 @@ in import ./make-test-python.nix {
                 targets = [ "127.0.0.1:${toString pushgwPort}" ];
               }
             ];
+            metric_relabel_configs = [
+              {
+                source_labels = [ "relabel_source_label" ];
+                target_label = "relabel_target_label";
+                action = "replace";
+                regex = "(.+)";
+                # For testing that match groups work
+                replacement = "$1 \${1}";
+              }
+            ];
           }
         ];
         rules = [
@@ -199,7 +211,7 @@ in import ./make-test-python.nix {
     # Let's test if pushing a metric to the pushgateway succeeds:
     prometheus.wait_for_unit("pushgateway.service")
     prometheus.succeed(
-        "echo 'some_metric 3.14' | "
+        "echo 'some_metric{relabel_source_label=\"${testmatch}\"} 3.14' | "
         + "curl -f --data-binary \@- "
         + "http://127.0.0.1:${toString pushgwPort}/metrics/job/some_job"
     )
@@ -218,6 +230,12 @@ in import ./make-test-python.nix {
 
     wait_for_metric(prometheus)
 
+    # Ensure relabelling via match
+    prometheus.succeed(
+       "curl -sf 'http://127.0.0.1:${toString queryPort}/api/v1/label/relabel_target_label/values' | "
+       "grep -q \"${testmatch} ${testmatch}\""
+    )
+
     # Let's test if the pushgateway persists metrics to the configured location.
     prometheus.wait_until_succeeds("test -e /var/lib/prometheus-pushgateway/metrics")
 
