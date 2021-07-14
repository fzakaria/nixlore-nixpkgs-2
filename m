From: "Elis Hirwing" <elis@hirwing.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/syncoid: Drop ZFS permissions after execution
Date: Wed, 14 Jul 2021 16:03:23 +0000
Message-ID: <130203.patch.64fc13d2db0e@nixpkgs.nixlore.dev>
In-Reply-To: <130203@nixpkgs.nixlore.dev>
References: <130203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130203/commits/64fc13d2db0e5f6505d03d10f0d183febae4ba24
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is done in the sanoid service, it would make sense to do the same
in the syncoid service.

Before execution: Delegate permission to the user
During execution: Do things
After execution: Drop the permissions for the user
---
 nixos/modules/services/backup/syncoid.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/backup/syncoid.nix b/nixos/modules/services/backup/syncoid.nix
index b764db1f14e4..8363860b00fa 100644
--- a/nixos/modules/services/backup/syncoid.nix
+++ b/nixos/modules/services/backup/syncoid.nix
@@ -196,15 +196,18 @@ in {
                  c.source c.target
                ])) (attrValues cfg.commands);
         after = [ "zfs.target" ];
-        serviceConfig = {
-          ExecStartPre = let
+        serviceConfig = let
+          zfsPermissions = permAction: let
             allowCmd = permissions: pool: lib.escapeShellArgs [
-              "+/run/booted-system/sw/bin/zfs" "allow"
+              "+/run/booted-system/sw/bin/zfs" permAction
               cfg.user (concatStringsSep "," permissions) pool
             ];
           in
             (map (allowCmd [ "hold" "send" "snapshot" "destroy" ]) (getPools "source")) ++
             (map (allowCmd [ "create" "mount" "receive" "rollback" ]) (getPools "target"));
+        in {
+          ExecStartPre = zfsPermissions "allow";
+          ExecStopPost = zfsPermissions "unallow";
           User = cfg.user;
           Group = cfg.group;
         };
