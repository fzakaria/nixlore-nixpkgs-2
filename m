From: "Zhaofeng Li" <hello@zhaofeng.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] nixos/moonraker: Remove database_path
Date: Sat, 19 Nov 2022 20:47:17 +0000
Message-ID: <201963.patch.9411ea9214a2@nixpkgs.nixlore.dev>
In-Reply-To: <201963@nixpkgs.nixlore.dev>
References: <201963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201963/commits/9411ea9214a23fda8ad17fbe2386dbdec4545457
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The database_path setting has been deprecated upstream. The database
now lives in `database` under the unified data path. It's same as the
path we've been forcing:

<https://github.com/Arksine/moonraker/blob/362bc1a3d3ad397416f7fc48b8efe33837428b90/moonraker/components/database.py#L83>
---
 nixos/modules/services/misc/moonraker.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/nixos/modules/services/misc/moonraker.nix b/nixos/modules/services/misc/moonraker.nix
index ba964734f281..a1e4d0ad17d8 100644
--- a/nixos/modules/services/misc/moonraker.nix
+++ b/nixos/modules/services/misc/moonraker.nix
@@ -135,9 +135,6 @@ in {
           port = cfg.port;
           klippy_uds_address = cfg.klipperSocket;
         };
-        database = {
-          database_path = "${cfg.stateDir}/database";
-        };
       } // (lib.optionalAttrs (cfg.configDir != null) {
         file_manager = {
           config_path = cfg.configDir;
