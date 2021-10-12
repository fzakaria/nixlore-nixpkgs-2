From: "Poscat" <poscat@mail.poscat.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/dovecot: enable PrivateTmp for the systemd service
Date: Tue, 12 Oct 2021 09:06:11 +0000
Message-ID: <141350.patch.c45332ed57ea@nixpkgs.nixlore.dev>
In-Reply-To: <141350@nixpkgs.nixlore.dev>
References: <141350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141350/commits/c45332ed57ea5afc327a430f5852d048793c1c2c
X-GitHub-Login: poscat0x04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/mail/dovecot.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/mail/dovecot.nix b/nixos/modules/services/mail/dovecot.nix
index 223f3bef77db..74bd6e5f611e 100644
--- a/nixos/modules/services/mail/dovecot.nix
+++ b/nixos/modules/services/mail/dovecot.nix
@@ -435,6 +435,7 @@ in
         Restart = "on-failure";
         RestartSec = "1s";
         RuntimeDirectory = [ "dovecot2" ];
+        PrivateTmp = true;
       };
 
       # When copying sieve scripts preserve the original time stamp
