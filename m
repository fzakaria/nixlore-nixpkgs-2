From: "artemislena" <artemis@artemislena.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/borgbackup: allow spaces in repo paths Escape the path with single quotes in the tmpfiles rule so that spaces in the path won't break the rule
Date: Thu, 23 Mar 2023 01:17:38 +0000
Message-ID: <222635.patch.6f47394aa76e@nixpkgs.nixlore.dev>
In-Reply-To: <222635@nixpkgs.nixlore.dev>
References: <222635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222635/commits/6f47394aa76e325d4c20064f9d2325f7b6184453
X-GitHub-Login: artemislena
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/backup/borgbackup.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/backup/borgbackup.nix b/nixos/modules/services/backup/borgbackup.nix
index d950ece31473..3c4de58f944e 100644
--- a/nixos/modules/services/backup/borgbackup.nix
+++ b/nixos/modules/services/backup/borgbackup.nix
@@ -166,7 +166,7 @@ let
   };
 
   mkRepoTmpfilesRule = cfg:
-    "d ${cfg.path} 0700 ${cfg.user} ${cfg.group}";
+    "d '${cfg.path}' 0700 ${cfg.user} ${cfg.group}";
 
   mkAuthorizedKey = cfg: appendOnly: key:
     let
