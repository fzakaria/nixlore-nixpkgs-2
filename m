From: "Zhaofeng Li" <hello@zhaofeng.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prometheus: Support metric_relabel_configs in scrapeConfigs
Date: Sat, 06 Feb 2021 21:01:23 +0000
Message-ID: <112207.patch.713b33cb265c@nixpkgs.nixlore.dev>
In-Reply-To: <112207@nixpkgs.nixlore.dev>
References: <112207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112207/commits/713b33cb265c08d735aaef8ce64e69f50d55d0a9
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/monitoring/prometheus/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/monitoring/prometheus/default.nix b/nixos/modules/services/monitoring/prometheus/default.nix
index 9103a6f932db..abf5a5501acb 100644
--- a/nixos/modules/services/monitoring/prometheus/default.nix
+++ b/nixos/modules/services/monitoring/prometheus/default.nix
@@ -383,7 +383,11 @@ let
       '';
 
       relabel_configs = mkOpt (types.listOf promTypes.relabel_config) ''
-        List of relabel configurations.
+        List of target relabel configurations.
+      '';
+
+      metric_relabel_configs = mkOpt (types.listOf promTypes.relabel_config) ''
+        List of metric relabel configurations.
       '';
 
       sample_limit = mkDefOpt types.int "0" ''
