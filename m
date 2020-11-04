From: "Nathan van Doorn" <nvd1234@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/zfs: remove unused forceImportAll option
Date: Wed, 04 Nov 2020 16:45:12 +0000
Message-ID: <102809.patch.740fccc5c2cc@nixpkgs.nixlore.dev>
In-Reply-To: <102809@nixpkgs.nixlore.dev>
References: <102809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102809/commits/740fccc5c2cc0729d5815aa08e01e5e53d7eb4e0
X-GitHub-Login: Taneb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like its functionality was (possibly accidentally) removed in #42269
---
 nixos/modules/tasks/filesystems/zfs.nix | 21 ---------------------
 1 file changed, 21 deletions(-)

diff --git a/nixos/modules/tasks/filesystems/zfs.nix b/nixos/modules/tasks/filesystems/zfs.nix
index 9ca7c6fb3431..bd823f85523d 100644
--- a/nixos/modules/tasks/filesystems/zfs.nix
+++ b/nixos/modules/tasks/filesystems/zfs.nix
@@ -173,23 +173,6 @@ in
         '';
       };
 
-      forceImportAll = mkOption {
-        type = types.bool;
-        default = true;
-        description = ''
-          Forcibly import all ZFS pool(s).
-
-          This is enabled by default for backwards compatibility purposes, but it is highly
-          recommended to disable this option, as it bypasses some of the safeguards ZFS uses
-          to protect your ZFS pools.
-
-          If you set this option to <literal>false</literal> and NixOS subsequently fails to
-          import your non-root ZFS pool(s), you should manually import each pool with
-          "zpool import -f &lt;pool-name&gt;", and then reboot. You should only need to do
-          this once.
-        '';
-      };
-
       requestEncryptionCredentials = mkOption {
         type = types.either types.bool (types.listOf types.str);
         default = true;
@@ -364,10 +347,6 @@ in
           assertion = config.networking.hostId != null;
           message = "ZFS requires networking.hostId to be set";
         }
-        {
-          assertion = !cfgZfs.forceImportAll || cfgZfs.forceImportRoot;
-          message = "If you enable boot.zfs.forceImportAll, you must also enable boot.zfs.forceImportRoot";
-        }
       ];
 
       virtualisation.lxd.zfsSupport = true;
