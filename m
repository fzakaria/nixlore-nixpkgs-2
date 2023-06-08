From: "Julien Moutinho" <julm+nixpkgs@sourcephile.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] nixos/syncoid: use DynamicUser=
Date: Thu, 08 Jun 2023 19:43:46 +0000
Message-ID: <236729.patch.9bb5b813697c@nixpkgs.nixlore.dev>
In-Reply-To: <236729@nixpkgs.nixlore.dev>
References: <236729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236729/commits/9bb5b813697c3435601fc089f4ce886c7bfdd920
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The following changes were previously in separate commits
but have been squashed to be able to rebase them
onto a treewide change applying nixfmt-rfc-style
on nixos/modules/services/backup/syncoid.nix
which introduced multiple untrackable conflicts.

Changes:

- nixos/syncoid: add destroy to localTargetAllow's default

syncoid[3282027]: Resuming interrupted zfs send/receive from rpool/var/mail to losurdo/backup/mermet/var/mail (~ UNKNOWN remaining):
syncoid[3282885]: cannot resume send: 'rpool/var/mail@autosnap_2021-10-17_15:00:19_hourly' used in the initial send no longer exists
syncoid[3282897]: cannot receive: failed to read from stream
syncoid[3282027]: WARN: resetting partially receive state because the snapshot source no longer exists
syncoid[3283326]: cannot destroy 'losurdo/backup/mermet/var/mail/%recv': permission denied

- nixos/syncoid: allow @timer syscalls

- nixos/syncoid: set TZ envvar

- nixos/syncoid: test sending to multiple targets

- nixos/syncoid: don't delegate permissions to source's parent
See https://github.com/NixOS/nixpkgs/pull/165204
and https://github.com/NixOS/nixpkgs/pull/180111

- nixos/syncoid: add support for LoadCredentialEncrypted=

- nixos/syncoid: zfs-unallow unused dynamic users

- nixos/syncoid: use NFTSet=
---
 nixos/modules/services/backup/syncoid.nix | 290 +++++++++++-----------
 nixos/tests/sanoid.nix                    |  77 +++---
 2 files changed, 185 insertions(+), 182 deletions(-)

diff --git a/nixos/modules/services/backup/syncoid.nix b/nixos/modules/services/backup/syncoid.nix
index 8bfb3d70a6e6..ea862dae7203 100644
--- a/nixos/modules/services/backup/syncoid.nix
+++ b/nixos/modules/services/backup/syncoid.nix
@@ -7,7 +7,7 @@
 let
   cfg = config.services.syncoid;
 
-  # Extract local dasaset names (so no datasets containing "@")
+  # Extract local dataset names (so no datasets containing "@")
   localDatasetName =
     d:
     lib.optionals (d != null) (
@@ -20,79 +20,13 @@ let
   # Escape as required by: https://www.freedesktop.org/software/systemd/man/systemd.unit.html
   escapeUnitName =
     name:
-    lib.concatMapStrings (s: if lib.isList s then "-" else s) (
+    lib.concatMapStrings (s: if builtins.isList s then "-" else s) (
       builtins.split "[^a-zA-Z0-9_.\\-]+" name
     );
 
-  # Function to build "zfs allow" commands for the filesystems we've delegated
-  # permissions to. It also checks if the target dataset exists before
-  # delegating permissions, if it doesn't exist we delegate it to the parent
-  # dataset (if it exists). This should solve the case of provisioning new
-  # datasets.
-  buildAllowCommand =
-    permissions: dataset:
-
-    "-+${pkgs.writeShellScript "zfs-allow-${dataset}" ''
-      # Here we explicitly use the booted system to guarantee the stable API needed by ZFS
-
-      # Run a ZFS list on the dataset to check if it exists
-      if ${
-        lib.escapeShellArgs [
-          "/run/booted-system/sw/bin/zfs"
-          "list"
-          dataset
-        ]
-      } 2>&1 >/dev/null; then
-        ${lib.escapeShellArgs [
-          "/run/booted-system/sw/bin/zfs"
-          "allow"
-          cfg.user
-          (lib.concatStringsSep "," permissions)
-          dataset
-        ]}
-      ${lib.optionalString ((dirOf dataset) != ".") ''
-        else
-          ${lib.escapeShellArgs [
-            "/run/booted-system/sw/bin/zfs"
-            "allow"
-            cfg.user
-            (lib.concatStringsSep "," permissions)
-            # Remove the last part of the path
-            (dirOf dataset)
-          ]}
-      ''}
-      fi
-    ''}";
-
-  # Function to build "zfs unallow" commands for the filesystems we've
-  # delegated permissions to. Here we unallow both the target but also
-  # on the parent dataset because at this stage we have no way of
-  # knowing if the allow command did execute on the parent dataset or
-  # not in the pre-hook. We can't run the same if in the post hook
-  # since the dataset should have been created at this point.
-  buildUnallowCommand =
-    permissions: dataset:
-
-    "-+${pkgs.writeShellScript "zfs-unallow-${dataset}" ''
-      # Here we explicitly use the booted system to guarantee the stable API needed by ZFS
-      ${lib.escapeShellArgs [
-        "/run/booted-system/sw/bin/zfs"
-        "unallow"
-        cfg.user
-        (lib.concatStringsSep "," permissions)
-        dataset
-      ]}
-      ${lib.optionalString ((dirOf dataset) != ".") (
-        lib.escapeShellArgs [
-          "/run/booted-system/sw/bin/zfs"
-          "unallow"
-          cfg.user
-          (lib.concatStringsSep "," permissions)
-          # Remove the last part of the path
-          (dirOf dataset)
-        ]
-      )}
-    ''}";
+  credentials = {
+    sshKey = "net.openoid.syncoid.sshKey";
+  };
 in
 {
 
@@ -104,52 +38,32 @@ in
     package = lib.mkPackageOption pkgs "sanoid" { };
 
     interval = lib.mkOption {
-      type = with lib.types; either str (listOf str);
+      type = lib.types.str;
       default = "hourly";
       example = "*-*-* *:15:00";
       description = ''
         Run syncoid at this interval. The default is to run hourly.
 
-        Must be in the format described in {manpage}`systemd.time(7)`.  This is
-        equivalent to adding a corresponding timer unit with
-        {option}`OnCalendar` set to the value given here.
-
-        Set to an empty list to avoid starting syncoid automatically.
-      '';
-    };
-
-    user = lib.mkOption {
-      type = lib.types.str;
-      default = "syncoid";
-      example = "backup";
-      description = ''
-        The user for the service. ZFS privilege delegation will be
-        automatically configured for any local pools used by syncoid if this
-        option is set to a user other than root. The user will be given the
-        "hold" and "send" privileges on any pool that has datasets being sent
-        and the "create", "mount", "receive", and "rollback" privileges on
-        any pool that has datasets being received.
+        The format is described in
+        {manpage}`systemd.time(7)`.
       '';
     };
 
-    group = lib.mkOption {
-      type = lib.types.str;
-      default = "syncoid";
-      example = "backup";
-      description = "The group for the service.";
-    };
-
     sshKey = lib.mkOption {
       type = with lib.types; nullOr (coercedTo path toString str);
       default = null;
       description = ''
-        SSH private key file to use to login to the remote system. Can be
-        overridden in individual commands.
+        SSH private key file to use to login to the remote system.
+        (as an absolute file path or Systemd credential name).
+        It can be overridden in individual commands.
+
+        If configured as a credential name it will be imported via `ImportCredential=` in the service configuration.
+        Refer to the systemd-creds documentation for more details <https://systemd.io/CREDENTIALS/>
       '';
     };
 
     localSourceAllow = lib.mkOption {
-      type = lib.types.listOf lib.types.str;
+      type = with lib.types; listOf str;
       # Permissions snapshot and destroy are in case --no-sync-snap is not used
       default = [
         "bookmark"
@@ -160,19 +74,22 @@ in
         "mount"
       ];
       description = ''
-        Permissions granted for the {option}`services.syncoid.user` user
-        for local source datasets. See
-        <https://openzfs.github.io/openzfs-docs/man/8/zfs-allow.8.html>
+        Permissions granted for the syncoid user for local source datasets.
+        See <https://openzfs.github.io/openzfs-docs/man/8/zfs-allow.8.html>
         for available permissions.
       '';
     };
 
     localTargetAllow = lib.mkOption {
-      type = lib.types.listOf lib.types.str;
+      type = with lib.types; listOf str;
+      # Permission destroy is required to reset broken receive states (zfs receive -A),
+      # which syncoid does when it fails to resume a receive state,
+      # when the snapshot it refers to has been destroyed on the source.
       default = [
         "change-key"
         "compression"
         "create"
+        "destroy"
         "mount"
         "mountpoint"
         "receive"
@@ -185,9 +102,8 @@ in
         "rollback"
       ];
       description = ''
-        Permissions granted for the {option}`services.syncoid.user` user
-        for local target datasets. See
-        <https://openzfs.github.io/openzfs-docs/man/8/zfs-allow.8.html>
+        Permissions granted for the syncoid user for local target datasets.
+        See <https://openzfs.github.io/openzfs-docs/man/8/zfs-allow.8.html>
         for available permissions.
         Make sure to include the `change-key` permission if you send raw encrypted datasets,
         the `compression` permission if you send raw compressed datasets, and so on.
@@ -196,7 +112,7 @@ in
     };
 
     commonArgs = lib.mkOption {
-      type = lib.types.listOf lib.types.str;
+      type = with lib.types; listOf str;
       default = [ ];
       example = [ "--no-sync-snap" ];
       description = ''
@@ -246,7 +162,8 @@ in
                 type = with lib.types; nullOr (coercedTo path toString str);
                 description = ''
                   SSH private key file to use to login to the remote system.
-                  Defaults to {option}`services.syncoid.sshKey` option.
+                  Defaults to {option}`services.syncoid.sshKey` option
+                  can use a different credential name.
                 '';
               };
 
@@ -294,13 +211,13 @@ in
                 '';
               };
 
-              useCommonArgs = lib.mkOption {
-                type = lib.types.bool;
-                default = true;
-                description = ''
-                  Whether to add the configured common arguments to this command.
-                '';
-              };
+              useCommonArgs =
+                lib.mkEnableOption ''
+                  configured common arguments to this command
+                ''
+                // {
+                  default = true;
+                };
 
               service = lib.mkOption {
                 type = lib.types.attrs;
@@ -339,22 +256,6 @@ in
   # Implementation
 
   config = lib.mkIf cfg.enable {
-    users = {
-      users = lib.mkIf (cfg.user == "syncoid") {
-        syncoid = {
-          group = cfg.group;
-          isSystemUser = true;
-          # For syncoid to be able to create /var/lib/syncoid/.ssh/
-          # and to use custom ssh_config or known_hosts.
-          home = "/var/lib/syncoid";
-          createHome = false;
-        };
-      };
-      groups = lib.mkIf (cfg.group == "syncoid") {
-        syncoid = { };
-      };
-    };
-
     systemd.services = lib.mapAttrs' (
       name: c:
       lib.nameValuePair "syncoid-${escapeUnitName name}" (
@@ -363,22 +264,100 @@ in
             description = "Syncoid ZFS synchronization from ${c.source} to ${c.target}";
             after = [ "zfs.target" ];
             startAt = cfg.interval;
-            # syncoid may need zpool to get feature@extensible_dataset
-            path = [ "/run/booted-system/sw/bin/" ];
+            # Here we explicitly use the booted system to guarantee the stable API needed by ZFS.
+            # Moreover syncoid may need zpool to get feature@extensible_dataset.
+            path = [ "/run/booted-system/sw" ];
+            # Prevents missing snapshots during DST changes
+            environment.TZ = "UTC";
+            # A custom LD_LIBRARY_PATH is needed to access in `getent passwd`
+            # the systemd's entry about the DynamicUser=,
+            # so that ssh won't fail with: "No user exists for uid $UID".
+            environment.LD_LIBRARY_PATH = config.system.nssModules.path;
             serviceConfig = {
               ExecStartPre =
-                (map (buildAllowCommand c.localSourceAllow) (localDatasetName c.source))
-                ++ (map (buildAllowCommand c.localTargetAllow) (localDatasetName c.target));
+                # Recursively remove any residual permissions
+                # given on local+descendant datasets (source, target or target's parent)
+                # to any currently unknown (hence unused) systemd dynamic users (UID/GID range 61184…65519),
+                # which happens when a crash has occurred
+                # during any previous run of a syncoid-*.service (not only this one).
+                map
+                  (
+                    dataset:
+                    "+"
+                    + pkgs.writeShellScript "zfs-unallow-unused-dynamic-users" ''
+                      set -eu
+                      zfs allow "$1" |
+                      sed -ne 's/^\t\(user\|group\) (unknown: \([0-9]\+\)).*/\1 \2/p' |
+                      {
+                        declare -A uids
+                        while read -r role id; do
+                          if [ "$id" -ge 61184 ] && [ "$id" -le 65519 ]; then
+                            case "$role" in
+                              (user) uids["$id"]=1;;
+                            esac
+                          fi
+                        done
+                        unset uids["$USER"]
+                        zfs unallow -r -u "$(printf %s, "''${!uids[@]}")" "$1"
+                      }
+                    ''
+                    + " "
+                    + lib.escapeShellArg dataset
+                  )
+                  (
+                    localDatasetName c.source
+                    ++ localDatasetName c.target
+                    ++ map builtins.dirOf (localDatasetName c.target)
+                  )
+                ++
+                  # For a local source, allow the localSourceAllow ZFS permissions.
+                  map (
+                    dataset:
+                    "+/run/booted-system/sw/bin/zfs allow $USER "
+                    + lib.escapeShellArgs [
+                      (lib.concatStringsSep "," c.localSourceAllow)
+                      dataset
+                    ]
+                  ) (localDatasetName c.source)
+                ++
+                  # For a local target, check if the dataset exists before delegating permissions,
+                  # and if it doesn't exist, delegate it to the parent dataset.
+                  # This should solve the case of provisioning new datasets.
+                  map (
+                    dataset:
+                    "+"
+                    + pkgs.writeShellScript "zfs-allow-target" ''
+                      dataset="$1"
+                      # Run a ZFS list on the dataset to check if it exists
+                      zfs list "$dataset" >/dev/null 2>/dev/null ||
+                        dataset="$(dirname "$dataset")"
+                      zfs allow "$USER" ${lib.escapeShellArg (lib.concatStringsSep "," c.localTargetAllow)} "$dataset"
+                    ''
+                    + " "
+                    + lib.escapeShellArg dataset
+                  ) (localDatasetName c.target);
               ExecStopPost =
-                (map (buildUnallowCommand c.localSourceAllow) (localDatasetName c.source))
-                ++ (map (buildUnallowCommand c.localTargetAllow) (localDatasetName c.target));
+                let
+                  zfsUnallow = dataset: "+/run/booted-system/sw/bin/zfs unallow $USER " + lib.escapeShellArg dataset;
+                in
+                map zfsUnallow (localDatasetName c.source)
+                ++
+                  # For a local target, unallow both the dataset and its parent,
+                  # because at this stage we have no way of knowing if the allow command
+                  # did execute on the parent dataset or not in the ExecStartPre=.
+                  # We can't run the same if-then-else in the post hook
+                  # since the dataset should have been created at this point.
+                  lib.concatMap (dataset: [
+                    (zfsUnallow dataset)
+                    (zfsUnallow (builtins.dirOf dataset))
+                  ]) (localDatasetName c.target);
               ExecStart = lib.escapeShellArgs (
                 [ "${cfg.package}/bin/syncoid" ]
                 ++ lib.optionals c.useCommonArgs cfg.commonArgs
-                ++ lib.optional c.recursive "-r"
+                ++ lib.optional c.recursive "--recursive"
                 ++ lib.optionals (c.sshKey != null) [
                   "--sshkey"
-                  c.sshKey
+                  "\${CREDENTIALS_DIRECTORY}/${credentials.sshKey}"
                 ]
                 ++ c.extraArgs
                 ++ [
@@ -391,10 +370,8 @@ in
                   c.target
                 ]
               );
-              User = cfg.user;
-              Group = cfg.group;
-              StateDirectory = [ "syncoid" ];
-              StateDirectoryMode = "700";
+              DynamicUser = true;
+              NFTSet = lib.optional config.networking.nftables.enable "user:inet:filter:nixos_syncoid_uids";
               # Prevent SSH control sockets of different syncoid services from interfering
               PrivateTmp = true;
               # Permissive access to /proc because syncoid
@@ -432,12 +409,14 @@ in
               RestrictRealtime = true;
               RestrictSUIDSGID = true;
               RootDirectory = "/run/syncoid/${escapeUnitName name}";
-              RootDirectoryStartOnly = true;
               BindPaths = [ "/dev/zfs" ];
               BindReadOnlyPaths = [
                 builtins.storeDir
                 "/etc"
                 "/run"
+                # Some programs hardcode /var/run
+                # eg. /var/run/avahi-daemon/socket to resolve *.local mDNS domains
+                "/var/run"
                 "/bin/sh"
               ];
               # Avoid useless mounting of RootDirectory= in the own RootDirectory= of ExecStart='s mount namespace.
@@ -466,13 +445,30 @@ in
               # This is for BindPaths= and BindReadOnlyPaths=
               # to allow traversal of directories they create in RootDirectory=.
               UMask = "0066";
-            };
+            }
+            // lib.optionalAttrs (cfg.sshKey != null) (
+              if lib.types.path.check cfg.sshKey then
+                {
+                  LoadCredential = [ "${credentials.sshKey}:${cfg.sshKey}" ];
+                }
+              else
+                {
+                  ImportCredential = [ "${cfg.sshKey}:${credentials.sshKey}" ];
+                }
+            );
           }
           cfg.service
           c.service
         ]
       )
     ) cfg.commands;
+
+    networking.nftables.ruleset = lib.mkBefore ''
+      table inet filter {
+        # A set containing the dynamic UIDs of the syncoid services currently active
+        set nixos_syncoid_uids { typeof meta skuid; }
+      }
+    '';
   };
 
   meta.maintainers = with lib.maintainers; [
diff --git a/nixos/tests/sanoid.nix b/nixos/tests/sanoid.nix
index e42fd54dfd82..2d0528449257 100644
--- a/nixos/tests/sanoid.nix
+++ b/nixos/tests/sanoid.nix
@@ -50,17 +50,21 @@ in
           enable = true;
           sshKey = "/var/lib/syncoid/id_ecdsa";
           commands = {
-            # Sync snapshot taken by sanoid
-            "pool/sanoid" = {
-              target = "root@target:pool/sanoid";
-              extraArgs = [
-                "--no-sync-snap"
-                "--create-bookmark"
-              ];
-            };
             # Take snapshot and sync
             "pool/syncoid".target = "root@target:pool/syncoid";
 
+            # Sync the same dataset to different targets
+            "pool/sanoid1" = {
+              source = "pool/sanoid";
+              target = "root@target:pool/sanoid1";
+              extraArgs = [ "--no-sync-snap" "--create-bookmark" ];
+            };
+            "pool/sanoid2" = {
+              source = "pool/sanoid";
+              target = "root@target:pool/sanoid2";
+              extraArgs = [ "--no-sync-snap" "--create-bookmark" ];
+            };
+
             # Test pool without parent (regression test for https://github.com/NixOS/nixpkgs/pull/180111)
             "pool".target = "root@target:pool/full-pool";
 
@@ -106,41 +110,44 @@ in
         "mkdir -m 700 -p /var/lib/syncoid",
         "cat '${snakeOilPrivateKey}' > /var/lib/syncoid/id_ecdsa",
         "chmod 600 /var/lib/syncoid/id_ecdsa",
-        "chown -R syncoid:syncoid /var/lib/syncoid/",
     )
 
-    assert len(source.succeed("zfs allow pool")) == 0, "Pool shouldn't have delegated permissions set before snapshotting"
-    assert len(source.succeed("zfs allow pool/sanoid")) == 0, "Sanoid dataset shouldn't have delegated permissions set before snapshotting"
-    assert len(source.succeed("zfs allow pool/syncoid")) == 0, "Syncoid dataset shouldn't have delegated permissions set before snapshotting"
+    with subtest("Take snapshots with sanoid"):
+      source.succeed("touch /mnt/pool/sanoid/test.txt")
+      source.succeed("touch /mnt/pool/compat/test.txt")
+      source.systemctl("start --wait sanoid.service")
 
-    # Take snapshot with sanoid
-    source.succeed("touch /mnt/pool/sanoid/test.txt")
-    source.succeed("touch /mnt/pool/compat/test.txt")
-    source.systemctl("start --wait sanoid.service")
+    # Add some unused dynamic users to the stateful allow list of ZFS datasets,
+    # simulating a state where they remain after the system crashed,
+    # to check they'll be correctly removed by the syncoid services.
+    # Each syncoid service run from now may reuse at most one of them for itself.
+    source.succeed(
+        "zfs allow -u $(printf %s, {61184..61200})65519 dedup pool",
+        "zfs allow -u $(printf %s, {61184..61200})65519 dedup pool/sanoid",
+        "zfs allow -u $(printf %s, {61184..61200})65519 dedup pool/syncoid",
+    )
 
-    assert len(source.succeed("zfs allow pool")) == 0, "Pool shouldn't have delegated permissions set after snapshotting"
-    assert len(source.succeed("zfs allow pool/sanoid")) == 0, "Sanoid dataset shouldn't have delegated permissions set after snapshotting"
-    assert len(source.succeed("zfs allow pool/syncoid")) == 0, "Syncoid dataset shouldn't have delegated permissions set after snapshotting"
+    with subtest("sync snapshots"):
+      target.wait_for_open_port(22)
+      source.succeed("touch /mnt/pool/syncoid/test.txt")
 
-    # Sync snapshots
-    target.wait_for_open_port(22)
-    source.succeed("touch /mnt/pool/syncoid/test.txt")
-    source.systemctl("start --wait syncoid-pool-sanoid.service")
-    target.succeed("cat /mnt/pool/sanoid/test.txt")
-    source.systemctl("start --wait syncoid-pool-syncoid.service")
-    source.systemctl("start --wait syncoid-pool-syncoid.service")
-    target.succeed("cat /mnt/pool/syncoid/test.txt")
+      source.systemctl("start --wait syncoid-pool-syncoid.service")
+      target.succeed("cat /mnt/pool/syncoid/test.txt")
 
-    assert(len(source.succeed("zfs list -H -t snapshot pool/syncoid").splitlines()) == 1), "Syncoid should only retain one sync snapshot"
+      source.systemctl("start --wait syncoid-pool-sanoid{1,2}.service")
+      target.succeed("cat /mnt/pool/sanoid1/test.txt")
+      target.succeed("cat /mnt/pool/sanoid2/test.txt")
 
-    source.systemctl("start --wait syncoid-pool.service")
-    target.succeed("[[ -d /mnt/pool/full-pool/syncoid ]]")
+      source.systemctl("start --wait syncoid-pool.service")
+      target.succeed("[[ -d /mnt/pool/full-pool/syncoid ]]")
 
-    source.systemctl("start --wait syncoid-pool-compat.service")
-    target.succeed("cat /mnt/pool/compat/test.txt")
+      source.systemctl("start --wait syncoid-pool-compat.service")
+      target.succeed("cat /mnt/pool/compat/test.txt")
 
-    assert len(source.succeed("zfs allow pool")) == 0, "Pool shouldn't have delegated permissions set after syncing snapshots"
-    assert len(source.succeed("zfs allow pool/sanoid")) == 0, "Sanoid dataset shouldn't have delegated permissions set after syncing snapshots"
-    assert len(source.succeed("zfs allow pool/syncoid")) == 0, "Syncoid dataset shouldn't have delegated permissions set after syncing snapshots"
+    assert len(source.succeed("zfs allow pool")) == 0, "Pool shouldn't have delegated permissions set after snapshotting"
+    assert len(source.succeed("zfs allow pool/sanoid")) == 0, "Sanoid dataset shouldn't have delegated permissions set after snapshotting"
+    assert len(source.succeed("zfs allow pool/syncoid")) == 0, "Syncoid dataset shouldn't have delegated permissions set after snapshotting"
+
+    assert(len(source.succeed("zfs list -H -t snapshot pool/syncoid").splitlines()) == 1), "Syncoid should only retain one sync snapshot"
   '';
 }
