From: "Lorenzo Manacorda" <lorenzo@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/prometheus: init kubernetes SD config
Date: Thu, 27 May 2021 14:16:14 +0000
Message-ID: <124588.patch.ac6ce2956fbd@nixpkgs.nixlore.dev>
In-Reply-To: <124588@nixpkgs.nixlore.dev>
References: <124588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124588/commits/ac6ce2956fbd7afd7b2a8d8bef79ef213a565443
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../monitoring/prometheus/default.nix         | 23 +++++++++++++++++++
 1 file changed, 23 insertions(+)

diff --git a/nixos/modules/services/monitoring/prometheus/default.nix b/nixos/modules/services/monitoring/prometheus/default.nix
index e08f23d8eb04..3bc0088d5102 100644
--- a/nixos/modules/services/monitoring/prometheus/default.nix
+++ b/nixos/modules/services/monitoring/prometheus/default.nix
@@ -378,6 +378,10 @@ let
         relevant Prometheus configuration docs</link> for more detail.
       '';
 
+      kubernetes_sd_configs = mkOpt (types.listOf promTypes.kubernetes_sd_config) ''
+        List of Kubernetes service discovery configurations.
+      '';
+
       static_configs = mkOpt (types.listOf promTypes.static_config) ''
         List of labeled target groups for this job.
       '';
@@ -613,6 +617,25 @@ let
     };
   };
 
+  promTypes.kubernetes_sd_config = types.submodule {
+    options = {
+      api_server = mkOpt types.str ''
+        The API server address.
+      '';
+
+      role = mkOption {
+        type = types.enum [ "node" "service" "pod" "endpoints" "ingress" ];
+        description = ''
+          The Kubernetes role of entities that should be discovered.
+        '';
+      };
+
+      tls_config = mkOpt promTypes.tls_config ''
+        Configures TLS settings.
+      '';
+    };
+  };
+
   promTypes.relabel_config = types.submodule {
     options = {
       source_labels = mkOpt (types.listOf types.str) ''
