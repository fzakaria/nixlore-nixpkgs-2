From: "Rasphino" <im.lihh@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] promtail: add environmentFile option
Date: Tue, 10 Jan 2023 13:55:08 +0000
Message-ID: <210046.patch.92511a290251@nixpkgs.nixlore.dev>
In-Reply-To: <210046@nixpkgs.nixlore.dev>
References: <210046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210046/commits/92511a290251434a418633b8c201b17fdeac09ee
X-GitHub-Login: Rasphino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/logging/promtail.nix | 20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/nixos/modules/services/logging/promtail.nix b/nixos/modules/services/logging/promtail.nix
index 9db82fd42b28..fbd13c2c2a39 100644
--- a/nixos/modules/services/logging/promtail.nix
+++ b/nixos/modules/services/logging/promtail.nix
@@ -22,6 +22,25 @@ in {
       '';
     };
 
+    environmentFile = mkOption {
+      type = types.nullOr types.path;
+      default = null;
+      description = lib.mdDoc ''
+        Environment file as defined in {manpage}`systemd.exec(5)`.
+
+        Secrets may be passed to the service without adding them to Nix store.
+        You can use environment variable references in the configuration by
+        adding `-config.expand-env=true` to `extraFlags` and use `\''${VAR}` in
+        the configuration.
+
+        ```
+        clients = [{
+          url = "https://\''${GRAFANA_API_KEY}@logs-prod-011.grafana.net/api/prom/push";
+        }];
+        ```
+      '';
+    };
+
     extraFlags = mkOption {
       type = listOf str;
       default = [];
@@ -45,6 +64,7 @@ in {
         Restart = "on-failure";
         TimeoutStopSec = 10;
 
+        EnvironmentFile = lib.mkIf (cfg.environmentFile != null) cfg.environmentFile;
         ExecStart = "${pkgs.promtail}/bin/promtail -config.file=${prettyJSON cfg.configuration} ${escapeShellArgs cfg.extraFlags}";
 
         ProtectSystem = "strict";
