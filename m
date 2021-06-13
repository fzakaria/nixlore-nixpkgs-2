From: =?utf-8?b?SmFuLU9saXZlciAnSmFub25hcmQnIE9wZGVuaMO2dmVs?= <jan.opdenhoevel@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/borgbackup: add extraPackages option
Date: Sun, 13 Jun 2021 15:18:45 +0000
Message-ID: <126759.patch.22c0a27d7374@nixpkgs.nixlore.dev>
In-Reply-To: <126759@nixpkgs.nixlore.dev>
References: <126759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126759/commits/22c0a27d73744513918a0ac8d47fe3d8b57f4869
X-GitHub-Login: JOOpdenhoevel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Needed to (properly) add additional packages for the hooks (e.g. btrfs-progs to create snapshots).
---
 nixos/modules/services/backup/borgbackup.nix | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/backup/borgbackup.nix b/nixos/modules/services/backup/borgbackup.nix
index 18fb29fd72a5..f36bb9adf46e 100644
--- a/nixos/modules/services/backup/borgbackup.nix
+++ b/nixos/modules/services/backup/borgbackup.nix
@@ -75,7 +75,7 @@ let
       description = "BorgBackup job ${name}";
       path = with pkgs; [
         borgbackup openssh
-      ];
+      ] ++ cfg.path;
       script = mkBackupScript cfg;
       serviceConfig = {
         User = cfg.user;
@@ -555,6 +555,18 @@ in {
             example = "--save-space";
           };
 
+          path = mkOption {
+            type = with types; listOf package;
+            default = [];
+            defaultText = literalExample "[]";
+            example = literalExample ''
+              with pkgs; [ btrfs-progs ]
+            '';
+            description = ''
+              Packages to be added to the service script path.This might be useful for example to
+              create a BTRFS snapshot of your data in the <literal>$preHook</literal>.
+            '';
+          };
         };
       }
     ));
