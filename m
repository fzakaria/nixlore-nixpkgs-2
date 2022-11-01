From: =?utf-8?q?Na=C3=AFm_Favier?= <n@monade.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] Update nixos/modules/services/web-apps/hedgedoc.nix
Date: Tue, 01 Nov 2022 22:17:16 +0000
Message-ID: <199053.patch.2044f776e0bb@nixpkgs.nixlore.dev>
In-Reply-To: <199053@nixpkgs.nixlore.dev>
References: <199053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199053/commits/2044f776e0bb525d85f7fe0828679c9eb2eea81b
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/hedgedoc.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/hedgedoc.nix b/nixos/modules/services/web-apps/hedgedoc.nix
index b935cec97683..f7263e7c2884 100644
--- a/nixos/modules/services/web-apps/hedgedoc.nix
+++ b/nixos/modules/services/web-apps/hedgedoc.nix
@@ -319,7 +319,7 @@ in
       hackmdPath = mkOption {
         type = types.nullOr types.str;
         default = "${cfg.package}/public/views/hackmd.ejs";
-        defaultText = "$''{cfg.package}/public/views/hackmd.ejs";
+        defaultText = literalExpression "\"\${cfg.package}/public/views/hackmd.ejs\"";
         description = lib.mdDoc ''
           Path to the hackmd template file.
           (Non-canonical paths are relative to HedgeDoc's base directory)
