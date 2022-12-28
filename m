From: "Niklas Gollenstede" <n.gollenstede@web.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/services/backup/syncoid: add per-command user option
Date: Wed, 28 Dec 2022 15:37:40 +0000
Message-ID: <208121.patch.c2dcd3226d62@nixpkgs.nixlore.dev>
In-Reply-To: <208121@nixpkgs.nixlore.dev>
References: <208121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208121/commits/c2dcd3226d62fc7cbe2e66a67080f4bbe289096d
X-GitHub-Login: NiklasGollenstede
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Allow specifying a different user for each `config.services.syncoid.commands`.
---
 nixos/modules/services/backup/syncoid.nix | 32 +++++++++++++++--------
 1 file changed, 21 insertions(+), 11 deletions(-)

diff --git a/nixos/modules/services/backup/syncoid.nix b/nixos/modules/services/backup/syncoid.nix
index 6188f1094630..c7be0354c7d5 100644
--- a/nixos/modules/services/backup/syncoid.nix
+++ b/nixos/modules/services/backup/syncoid.nix
@@ -21,7 +21,7 @@ let
   # delegating permissions, if it doesn't exist we delegate it to the parent
   # dataset (if it exists). This should solve the case of provisoning new
   # datasets.
-  buildAllowCommand = permissions: dataset: (
+  buildAllowCommand = permissions: user: dataset: (
     "-+${pkgs.writeShellScript "zfs-allow-${dataset}" ''
       # Here we explicitly use the booted system to guarantee the stable API needed by ZFS
 
@@ -34,7 +34,7 @@ let
         ${lib.escapeShellArgs [
           "/run/booted-system/sw/bin/zfs"
           "allow"
-          cfg.user
+          user
           (concatStringsSep "," permissions)
           dataset
         ]}
@@ -43,7 +43,7 @@ let
           ${lib.escapeShellArgs [
             "/run/booted-system/sw/bin/zfs"
             "allow"
-            cfg.user
+            user
             (concatStringsSep "," permissions)
             # Remove the last part of the path
             (builtins.dirOf dataset)
@@ -59,20 +59,20 @@ let
   # knowing if the allow command did execute on the parent dataset or
   # not in the pre-hook. We can't run the same if in the post hook
   # since the dataset should have been created at this point.
-  buildUnallowCommand = permissions: dataset: (
+  buildUnallowCommand = permissions: user: dataset: (
     "-+${pkgs.writeShellScript "zfs-unallow-${dataset}" ''
       # Here we explicitly use the booted system to guarantee the stable API needed by ZFS
       ${lib.escapeShellArgs [
         "/run/booted-system/sw/bin/zfs"
         "unallow"
-        cfg.user
+        user
         (concatStringsSep "," permissions)
         dataset
       ]}
       ${lib.optionalString ((builtins.dirOf dataset) != ".") (lib.escapeShellArgs [
         "/run/booted-system/sw/bin/zfs"
         "unallow"
-        cfg.user
+        user
         (concatStringsSep "," permissions)
         # Remove the last part of the path
         (builtins.dirOf dataset)
@@ -202,6 +202,15 @@ in
 
           recursive = mkEnableOption (lib.mdDoc ''the transfer of child datasets'');
 
+          user = mkOption {
+            type = types.str;
+            example = "backup-to-\${target}";
+            description = lib.mdDoc ''
+              The local user for this transfer command, overriding {option}`services.syncoid.user`.
+              With privilege delegation (i.e. with a user other than `root`), and when multiple commands involve the same dataset, it is important to use a different local user for each of those commands, as otherwise permissions can get removed when one command finishes, but the others are still in progress.
+            '';
+          };
+
           sshKey = mkOption {
             type = types.nullOr types.path;
             # Prevent key from being copied to store
@@ -281,6 +290,7 @@ in
         };
         config = {
           source = mkDefault name;
+          user = mkDefault cfg.user;
           sshKey = mkDefault cfg.sshKey;
           localSourceAllow = mkDefault cfg.localSourceAllow;
           localTargetAllow = mkDefault cfg.localTargetAllow;
@@ -326,11 +336,11 @@ in
             path = [ "/run/booted-system/sw/bin/" ];
             serviceConfig = {
               ExecStartPre =
-                (map (buildAllowCommand c.localSourceAllow) (localDatasetName c.source)) ++
-                (map (buildAllowCommand c.localTargetAllow) (localDatasetName c.target));
+                (map (buildAllowCommand c.localSourceAllow c.user) (localDatasetName c.source)) ++
+                (map (buildAllowCommand c.localTargetAllow c.user) (localDatasetName c.target));
               ExecStopPost =
-                (map (buildUnallowCommand c.localSourceAllow) (localDatasetName c.source)) ++
-                (map (buildUnallowCommand c.localTargetAllow) (localDatasetName c.target));
+                (map (buildUnallowCommand c.localSourceAllow c.user) (localDatasetName c.source)) ++
+                (map (buildUnallowCommand c.localTargetAllow c.user) (localDatasetName c.target));
               ExecStart = lib.escapeShellArgs ([ "${pkgs.sanoid}/bin/syncoid" ]
                 ++ optionals c.useCommonArgs cfg.commonArgs
                 ++ optional c.recursive "-r"
@@ -345,7 +355,7 @@ in
                 c.source
                 c.target
               ]);
-              User = cfg.user;
+              User = c.user;
               Group = cfg.group;
               StateDirectory = [ "syncoid" ];
               StateDirectoryMode = "700";
