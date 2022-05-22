From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/postfix: make postfix-setup RemainAfterExit
Date: Sun, 22 May 2022 10:36:26 +0000
Message-ID: <173978.patch.27530ba856d1@nixpkgs.nixlore.dev>
In-Reply-To: <173978@nixpkgs.nixlore.dev>
References: <173978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173978/commits/27530ba856d1d5bbd064fcf17e1ab6e43ec6aa77
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise, it wouldn't get restarted when a new system configuration
was activatad, so the Postfix configuration wouldn't be updated.

Fixes: fb2fa1b50fe ("nixos/postfix: pull setup into its own unit")
---
 nixos/modules/services/mail/postfix.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/mail/postfix.nix b/nixos/modules/services/mail/postfix.nix
index da14b6eef7ed..de00c87b95a5 100644
--- a/nixos/modules/services/mail/postfix.nix
+++ b/nixos/modules/services/mail/postfix.nix
@@ -725,6 +725,7 @@ in
 
       systemd.services.postfix-setup =
         { description = "Setup for Postfix mail server";
+          serviceConfig.RemainAfterExit = true;
           serviceConfig.Type = "oneshot";
           script = ''
             # Backwards compatibility
