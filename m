From: "talyz" <kim.lindberger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/fail2ban: Remove `reloadIfChanged = true`
Date: Wed, 16 Jun 2021 09:11:55 +0000
Message-ID: <127063.patch.b4c069b1476a@nixpkgs.nixlore.dev>
In-Reply-To: <127063@nixpkgs.nixlore.dev>
References: <127063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127063/commits/b4c069b1476a92a540e906ef95cd7fb380d29c63
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes the service fail when upgrading the package, so let's
properly restart it instead.
---
 nixos/modules/services/security/fail2ban.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/services/security/fail2ban.nix b/nixos/modules/services/security/fail2ban.nix
index 0c24972823dd..07702bfb9d0f 100644
--- a/nixos/modules/services/security/fail2ban.nix
+++ b/nixos/modules/services/security/fail2ban.nix
@@ -257,7 +257,6 @@ in
       partOf = optional config.networking.firewall.enable "firewall.service";
 
       restartTriggers = [ fail2banConf jailConf pathsConf ];
-      reloadIfChanged = true;
 
       path = [ cfg.package cfg.packageFirewall pkgs.iproute2 ] ++ cfg.extraPackages;
 
