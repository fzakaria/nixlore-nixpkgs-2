From: "Tim Windelschmidt" <tim@monogon.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] add configSource for alertmanager
Date: Thu, 05 Oct 2023 13:41:19 +0000
Message-ID: <259183.patch.716d139d1de0@nixpkgs.nixlore.dev>
In-Reply-To: <259183@nixpkgs.nixlore.dev>
References: <259183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259183/commits/716d139d1de05752ee9b6a8008e347a61c2f2fc4
X-GitHub-Login: fionera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../monitoring/prometheus/alertmanager.nix    | 20 ++++++++++++++++---
 1 file changed, 17 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/monitoring/prometheus/alertmanager.nix b/nixos/modules/services/monitoring/prometheus/alertmanager.nix
index 987f17c2c6e6..58506f322e9a 100644
--- a/nixos/modules/services/monitoring/prometheus/alertmanager.nix
+++ b/nixos/modules/services/monitoring/prometheus/alertmanager.nix
@@ -17,7 +17,10 @@ let
     yml = if cfg.configText != null then
         pkgs.writeText "alertmanager.yml" cfg.configText
         else mkConfigFile;
-    in checkedConfig yml;
+    in
+      if cfg.configSource != null then
+      checkedConfig cfg.configSource
+      else checkedConfig yml;
 
   cmdlineArgs = cfg.extraFlags ++ [
     "--config.file /tmp/alert-manager-substituted.yaml"
@@ -72,6 +75,17 @@ in {
         '';
       };
 
+      configSource = mkOption {
+        type = types.nullOr types.path;
+        default = null;
+        description = lib.mdDoc ''
+          Alertmanager configuration as YAML file. If non-null, this option
+          defines the text that is written to alertmanager.yml. If null, the
+          contents of alertmanager.yml is generated from the structured config
+          options or configText.
+        '';
+      };
+
       checkConfig = mkOption {
         type = types.bool;
         default = true;
@@ -171,9 +185,9 @@ in {
   config = mkMerge [
     (mkIf cfg.enable {
       assertions = singleton {
-        assertion = cfg.configuration != null || cfg.configText != null;
+        assertion = cfg.configuration != null || cfg.configText != null || cfg.configSource != null;
         message = "Can not enable alertmanager without a configuration. "
-         + "Set either the `configuration` or `configText` attribute.";
+         + "Set either the `configuration`, `configText` or `configSource` attribute.";
       };
     })
     (mkIf cfg.enable {
