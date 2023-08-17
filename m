From: "Lucas Hazel" <lucas@hazel.id.au>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update default.nix
Date: Thu, 17 Aug 2023 02:37:53 +0000
Message-ID: <249664.patch.9eb5757ee301@nixpkgs.nixlore.dev>
In-Reply-To: <249664@nixpkgs.nixlore.dev>
References: <249664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249664/commits/9eb5757ee301c17d282aee031e1ccf3c44e47126
X-GitHub-Login: lugeha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix default for options.services.vaultwarden.config
---
 nixos/modules/services/security/vaultwarden/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/services/security/vaultwarden/default.nix b/nixos/modules/services/security/vaultwarden/default.nix
index d22e6b5b40cd..7e7a16a1949e 100644
--- a/nixos/modules/services/security/vaultwarden/default.nix
+++ b/nixos/modules/services/security/vaultwarden/default.nix
@@ -60,7 +60,6 @@ in {
     config = mkOption {
       type = attrsOf (nullOr (oneOf [ bool int str ]));
       default = {
-        config = {
           ROCKET_ADDRESS = "::1"; # default to localhost
           ROCKET_PORT = 8222;
         };
