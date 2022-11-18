From: "Tyler Langlois" <tjl@byu.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/grafana: update auto_assign_org_role valid values
Date: Fri, 18 Nov 2022 20:56:33 +0000
Message-ID: <201807.patch.f14f26109ecd@nixpkgs.nixlore.dev>
In-Reply-To: <201807@nixpkgs.nixlore.dev>
References: <201807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201807/commits/f14f26109ecdedd6c74c0a44cfdb1cb05afef118
X-GitHub-Login: tylerjl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Per the 9.2 documentation: https://grafana.com/docs/grafana/latest/setup-grafana/configure-grafana/#auto_assign_org_role
---
 nixos/modules/services/monitoring/grafana.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/monitoring/grafana.nix b/nixos/modules/services/monitoring/grafana.nix
index 52d5cab9f515..c2b55598f91d 100644
--- a/nixos/modules/services/monitoring/grafana.nix
+++ b/nixos/modules/services/monitoring/grafana.nix
@@ -546,7 +546,7 @@ in {
             auto_assign_org_role = mkOption {
               description = lib.mdDoc "Default role new users will be auto assigned.";
               default = "Viewer";
-              type = types.enum ["Viewer" "Editor"];
+              type = types.enum ["Admin" "Viewer" "Editor"];
             };
           };
 
