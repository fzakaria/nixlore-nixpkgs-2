From: "fluepke" <fabian@luepke.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] Add metric_relabel_configs to prometheus scrapeConfig
Date: Tue, 02 Feb 2021 20:48:36 +0000
Message-ID: <111682.patch.4ba6c823aef5@nixpkgs.nixlore.dev>
In-Reply-To: <111682@nixpkgs.nixlore.dev>
References: <111682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111682/commits/4ba6c823aef58f814d8041fdcb4a72115e854ee0
X-GitHub-Login: Fluepke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/monitoring/prometheus/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/modules/services/monitoring/prometheus/default.nix b/nixos/modules/services/monitoring/prometheus/default.nix
index 9103a6f932db..ebb86e9cbb3f 100644
--- a/nixos/modules/services/monitoring/prometheus/default.nix
+++ b/nixos/modules/services/monitoring/prometheus/default.nix
@@ -386,6 +386,10 @@ let
         List of relabel configurations.
       '';
 
+      metric_relabel_configs = mkOpt (types.listOf promTypes.relabel_config) ''
+        List of metric relabel configurations
+      '';
+
       sample_limit = mkDefOpt types.int "0" ''
         Per-scrape limit on number of scraped samples that will be accepted.
         If more than this number of samples are present after metric relabelling
