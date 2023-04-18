From: =?utf-8?q?Jean-Fran=C3=A7ois_Roche?= <jfroche@pyxel.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/sanoid: add option to define zfs permissions
Date: Tue, 18 Apr 2023 16:19:13 +0000
Message-ID: <226887.patch.3ee1658d67cb@nixpkgs.nixlore.dev>
In-Reply-To: <226887@nixpkgs.nixlore.dev>
References: <226887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226887/commits/3ee1658d67cb40099ae1c0a0e3a351ba6ed414a8
X-GitHub-Login: jfroche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With this option, users have the ability to define ZFS permissions for both the Sanoid service as well as its post/pre/prune scripts.
---
 nixos/modules/services/backup/sanoid.nix | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/backup/sanoid.nix b/nixos/modules/services/backup/sanoid.nix
index aae77cee07d0..41dfedeb448f 100644
--- a/nixos/modules/services/backup/sanoid.nix
+++ b/nixos/modules/services/backup/sanoid.nix
@@ -167,6 +167,17 @@ in
         for allowed options.
       '';
     };
+
+    zfsPermissions = mkOption {
+      type = types.listOf types.str;
+      default = [ "snapshot" "mount" "destroy" ];
+      example = [ ];
+      description = lib.mdDoc ''
+        List of zfs permission to grant to sanoid and its post/pre/prune scripts.
+        See https://openzfs.github.io/openzfs-docs/man/8/zfs-allow.8.html for the list of available permissions
+      '';
+    };
+
   };
 
   # Implementation
@@ -180,8 +191,8 @@ in
     systemd.services.sanoid = {
       description = "Sanoid snapshot service";
       serviceConfig = {
-        ExecStartPre = (map (buildAllowCommand "allow" [ "snapshot" "mount" "destroy" ]) datasets);
-        ExecStopPost = (map (buildAllowCommand "unallow" [ "snapshot" "mount" "destroy" ]) datasets);
+        ExecStartPre = (map (buildAllowCommand "allow" cfg.zfsPermissions) datasets);
+        ExecStopPost = (map (buildAllowCommand "unallow" cfg.zfsPermissions) datasets);
         ExecStart = lib.escapeShellArgs ([
           "${cfg.package}/bin/sanoid"
           "--cron"
