From: "Frank Sergeant" <frank@nepotism.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] "nixos/nullmailer: add missing directory /var/spool/nullmailer/failed
Date: Tue, 24 Nov 2020 20:21:29 +0000
Message-ID: <104800.patch.119a27a54941@nixpkgs.nixlore.dev>
In-Reply-To: <104800@nixpkgs.nixlore.dev>
References: <104800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104800/commits/119a27a5494127f0d47c2241cccff6d413669c5b
X-GitHub-Login: franksergeant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the /var/spool/nullmailer/failed directory, failed messages stay
in /var/spool/nullmailer/queue, but should not.
---
 nixos/modules/services/mail/nullmailer.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/mail/nullmailer.nix b/nixos/modules/services/mail/nullmailer.nix
index fe3f8ef9b391..9f1b54e0f364 100644
--- a/nixos/modules/services/mail/nullmailer.nix
+++ b/nixos/modules/services/mail/nullmailer.nix
@@ -219,7 +219,7 @@ with lib;
       after = [ "network.target" ];
 
       preStart = ''
-        mkdir -p /var/spool/nullmailer/{queue,tmp}
+        mkdir -p /var/spool/nullmailer/{queue,tmp,failed}
         rm -f /var/spool/nullmailer/trigger && mkfifo -m 660 /var/spool/nullmailer/trigger
       '';
 
