From: "Sarah Brofeldt" <sarah@qtr.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/tests/prometheus: Test runtime substitution
Date: Wed, 23 Jun 2021 11:26:50 +0000
Message-ID: <127889.patch.e5f1892a10ca@nixpkgs.nixlore.dev>
In-Reply-To: <127889@nixpkgs.nixlore.dev>
References: <127889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127889/commits/e5f1892a10caff5b6236d03fb4975a47b988808e
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/prometheus.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/prometheus.nix b/nixos/tests/prometheus.nix
index 510cae2130c4..9fbc0b6f57c0 100644
--- a/nixos/tests/prometheus.nix
+++ b/nixos/tests/prometheus.nix
@@ -31,6 +31,7 @@ let
   };
 
   testmatch = "match group test";
+  testsubstitution = "substitution test";
 
 in import ./make-test-python.nix {
   name = "prometheus";
@@ -43,6 +44,10 @@ in import ./make-test-python.nix {
       networking.firewall.allowedTCPPorts = [ grpcPort ];
       services.prometheus = {
         enable = true;
+        environmentFile = pkgs.writeText "environment" ''
+          foo="${testsubstitution}"
+        '';
+        environmentVariables = [ "$foo" ];
         scrapeConfigs = [
           {
             job_name = "prometheus";
@@ -68,7 +73,7 @@ in import ./make-test-python.nix {
                 action = "replace";
                 regex = "(.+)";
                 # For testing that match groups work
-                replacement = "$1 \${1}";
+                replacement = "$1 \${1} \${foo}";
               }
             ];
           }
@@ -233,7 +238,7 @@ in import ./make-test-python.nix {
     # Ensure relabelling via match
     prometheus.succeed(
        "curl -sf 'http://127.0.0.1:${toString queryPort}/api/v1/label/relabel_target_label/values' | "
-       "grep -q \"${testmatch} ${testmatch}\""
+       "grep -q \"${testmatch} ${testmatch} ${testsubstitution}\""
     )
 
     # Let's test if the pushgateway persists metrics to the configured location.
