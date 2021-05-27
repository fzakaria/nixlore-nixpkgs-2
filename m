From: "Lorenzo Manacorda" <lorenzo@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/tests/prometheus: add kubernetes_sd_configs block
Date: Thu, 27 May 2021 14:16:15 +0000
Message-ID: <124588.patch.909a90e2a807@nixpkgs.nixlore.dev>
In-Reply-To: <124588@nixpkgs.nixlore.dev>
References: <124588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124588/commits/909a90e2a807f2bfd4773def6c8d1b4831cc951e
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/prometheus.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/nixos/tests/prometheus.nix b/nixos/tests/prometheus.nix
index 70ac78a4a468..44692b36bfac 100644
--- a/nixos/tests/prometheus.nix
+++ b/nixos/tests/prometheus.nix
@@ -60,6 +60,15 @@ in import ./make-test-python.nix {
               }
             ];
           }
+          # This is only here to test the resulting configuration.
+          # No Kubernetes clusters are spun up.
+          {
+            job_name = "kubernetes-sd";
+            kubernetes_sd_configs = [{
+              role = "node";
+              api_server = "http://127.0.0.1:8001";
+            }];
+          }
         ];
         rules = [
           ''
