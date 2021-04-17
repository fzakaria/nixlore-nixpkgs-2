From: "Ben Wolsieffer" <benwolsieffer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nullmailer: set isSystemUser for user
Date: Sat, 17 Apr 2021 01:48:19 +0000
Message-ID: <119677.patch.3b839e79ef23@nixpkgs.nixlore.dev>
In-Reply-To: <119677@nixpkgs.nixlore.dev>
References: <119677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119677/commits/3b839e79ef235f897c6c5e437a00157587695588
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is required after 7a87973b4ced86e1ba94ee84449979d6afebc9ea
---
 nixos/modules/services/mail/nullmailer.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/mail/nullmailer.nix b/nixos/modules/services/mail/nullmailer.nix
index fe3f8ef9b391..ce143a472b01 100644
--- a/nixos/modules/services/mail/nullmailer.nix
+++ b/nixos/modules/services/mail/nullmailer.nix
@@ -203,6 +203,7 @@ with lib;
     users = {
       users.${cfg.user} = {
         description = "Nullmailer relay-only mta user";
+        isSystemUser = true;
         group = cfg.group;
       };
 
