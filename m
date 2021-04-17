From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nullmailer: set isSystemUser
Date: Sat, 17 Apr 2021 10:30:36 +0000
Message-ID: <119698.patch.6c961dddd13b@nixpkgs.nixlore.dev>
In-Reply-To: <119698@nixpkgs.nixlore.dev>
References: <119698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119698/commits/6c961dddd13b195c7425d33637551f21576f310d
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

setting users.users.name.{isSystemUser,isNormalUser} is required since #115332
---
 nixos/modules/services/mail/nullmailer.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/mail/nullmailer.nix b/nixos/modules/services/mail/nullmailer.nix
index fe3f8ef9b391..09874ca0ed75 100644
--- a/nixos/modules/services/mail/nullmailer.nix
+++ b/nixos/modules/services/mail/nullmailer.nix
@@ -204,6 +204,7 @@ with lib;
       users.${cfg.user} = {
         description = "Nullmailer relay-only mta user";
         group = cfg.group;
+        isSystemUser = true;
       };
 
       groups.${cfg.group} = { };
