From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/mailman: set RemainAfterExit for settings
Date: Thu, 18 May 2023 13:55:06 +0000
Message-ID: <232623.patch.99df70a34f18@nixpkgs.nixlore.dev>
In-Reply-To: <232623@nixpkgs.nixlore.dev>
References: <232623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232623/commits/99df70a34f1885ada196d0bca550e85d93c2fb14
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to be required to have the unit re-run if
services.mailman.restApiPassFile gets set.
---
 nixos/modules/services/mail/mailman.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/mail/mailman.nix b/nixos/modules/services/mail/mailman.nix
index ded30736440e..ec2a19f58bb1 100644
--- a/nixos/modules/services/mail/mailman.nix
+++ b/nixos/modules/services/mail/mailman.nix
@@ -503,6 +503,7 @@ in {
         path = with pkgs; [ jq ];
         after = optional withPostgresql "postgresql.service";
         requires = optional withPostgresql "postgresql.service";
+        serviceConfig.RemainAfterExit = true;
         serviceConfig.Type = "oneshot";
         script = ''
           install -m0750 -o mailman -g mailman ${mailmanCfgFile} /etc/mailman.cfg
