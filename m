From: "Otavio Salvador" <otavio@ossystems.com.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/restic: use postStop for `backupCleanupCommand`
Date: Thu, 06 Oct 2022 14:07:53 +0000
Message-ID: <194756.patch.8a529501b72c@nixpkgs.nixlore.dev>
In-Reply-To: <194756@nixpkgs.nixlore.dev>
References: <194756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194756/commits/8a529501b72c23ec1cf261a7777557a83611c7e9
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That way the `backupCleanupCommand` can also run when the backup service
failed for some reason.

Fixes: #182089.
Signed-off-by: Otavio Salvador <otavio@ossystems.com.br>
(cherry picked from commit 7e8e00d656a145a8c72aae94c7d244f25e8f3594)
---
 nixos/modules/services/backup/restic.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/backup/restic.nix b/nixos/modules/services/backup/restic.nix
index 333fdd494e3b..a8e7a8b70dfa 100644
--- a/nixos/modules/services/backup/restic.nix
+++ b/nixos/modules/services/backup/restic.nix
@@ -312,7 +312,7 @@ in
               ''}
             '';
           } // optionalAttrs (backup.dynamicFilesFrom != null || backup.backupCleanupCommand != null) {
-            postStart = ''
+            postStop = ''
               ${optionalString (backup.backupCleanupCommand != null) ''
                 ${pkgs.writeScript "backupCleanupCommand" backup.backupCleanupCommand}
               ''}
