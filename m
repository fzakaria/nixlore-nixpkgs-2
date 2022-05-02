From: "Alvar Penning" <post@0x21.biz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/restic-rest-server: prometheusNoAuth flag
Date: Mon, 02 May 2022 11:05:50 +0000
Message-ID: <171238.patch.d20409892af2@nixpkgs.nixlore.dev>
In-Reply-To: <171238@nixpkgs.nixlore.dev>
References: <171238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171238/commits/d20409892af2d9ecfb754cfa68676b47b70fa7a5
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/backup/restic-rest-server.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/nixos/modules/services/backup/restic-rest-server.nix b/nixos/modules/services/backup/restic-rest-server.nix
index 4717119f178a..76fc3337c936 100644
--- a/nixos/modules/services/backup/restic-rest-server.nix
+++ b/nixos/modules/services/backup/restic-rest-server.nix
@@ -49,6 +49,12 @@ in
       description = "Enable Prometheus metrics at /metrics.";
     };
 
+    prometheusNoAuth = mkOption {
+      default = false;
+      type = types.bool;
+      description = "Disable auth for Prometheus /metrics endpoint.";
+    };
+
     extraFlags = mkOption {
       type = types.listOf types.str;
       default = [];
@@ -78,6 +84,7 @@ in
           ${optionalString cfg.appendOnly "--append-only"} \
           ${optionalString cfg.privateRepos "--private-repos"} \
           ${optionalString cfg.prometheus "--prometheus"} \
+          ${optionalString cfg.prometheusNoAuth "--prometheus-no-auth"} \
           ${escapeShellArgs cfg.extraFlags} \
         '';
         Type = "simple";
