From: "toonn" <toonn@toonn.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] nixos/borgbackup: Fix restartSec type
Date: Wed, 30 Sep 2020 20:15:47 +0000
Message-ID: <99196.patch.fd9d18520621@nixpkgs.nixlore.dev>
In-Reply-To: <99196@nixpkgs.nixlore.dev>
References: <99196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99196/commits/fd9d18520621768ca315b6e1879b9db3d6d289b4
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/backup/borgbackup.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/backup/borgbackup.nix b/nixos/modules/services/backup/borgbackup.nix
index bf7e04a1cfe7..041785ab9e0e 100644
--- a/nixos/modules/services/backup/borgbackup.nix
+++ b/nixos/modules/services/backup/borgbackup.nix
@@ -349,7 +349,7 @@ in {
           };
 
           restartSec = mkOption {
-            type = with types; nullOr (either str (listOf str));
+            type = with types; nullOr str;
             default = null;
             description = ''
               Whether and how soon a failed backup should be restarted.
