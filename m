From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/grafana-image-renderer: fix setting name
Date: Thu, 27 Apr 2023 13:44:05 +0000
Message-ID: <228529.patch.bf520d52d4d3@nixpkgs.nixlore.dev>
In-Reply-To: <228529@nixpkgs.nixlore.dev>
References: <228529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228529/commits/bf520d52d4d3677376a3b7043c773d02293f1684
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8f172ed10a376e5611c173e293510dbe946aab4b)
---
 nixos/modules/services/monitoring/grafana-image-renderer.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/monitoring/grafana-image-renderer.nix b/nixos/modules/services/monitoring/grafana-image-renderer.nix
index 7ea17b07567c..36258866646a 100644
--- a/nixos/modules/services/monitoring/grafana-image-renderer.nix
+++ b/nixos/modules/services/monitoring/grafana-image-renderer.nix
@@ -107,7 +107,7 @@ in {
     ];
 
     services.grafana.settings.rendering = mkIf cfg.provisionGrafana {
-      url = "http://localhost:${toString cfg.settings.service.port}/render";
+      server_url = "http://localhost:${toString cfg.settings.service.port}/render";
       callback_url = "http://localhost:${toString config.services.grafana.settings.server.http_port}";
     };
 
