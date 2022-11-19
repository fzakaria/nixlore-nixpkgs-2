From: "Zhaofeng Li" <hello@zhaofeng.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] nixos/moonraker: Pass -d (data-path) to moonraker
Date: Sat, 19 Nov 2022 20:47:15 +0000
Message-ID: <201963.patch.765837218555@nixpkgs.nixlore.dev>
In-Reply-To: <201963@nixpkgs.nixlore.dev>
References: <201963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201963/commits/76583721855538f906f451d5711fa65729975299
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Moonraker now stores a few more paths under data-path which defaults
to $HOME.
---
 nixos/modules/services/misc/moonraker.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/moonraker.nix b/nixos/modules/services/misc/moonraker.nix
index 574df6d09ab0..5e29c1052381 100644
--- a/nixos/modules/services/misc/moonraker.nix
+++ b/nixos/modules/services/misc/moonraker.nix
@@ -149,7 +149,7 @@ in {
       script = ''
         cp /etc/moonraker.cfg ${cfg.configDir}/moonraker-temp.cfg
         chmod u+w ${cfg.configDir}/moonraker-temp.cfg
-        exec ${pkg}/bin/moonraker -c ${cfg.configDir}/moonraker-temp.cfg
+        exec ${pkg}/bin/moonraker -d ${cfg.stateDir} -c ${cfg.configDir}/moonraker-temp.cfg
       '';
 
       # Needs `ip` command
