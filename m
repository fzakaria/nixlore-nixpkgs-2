From: "datafoo" <datafoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/syncoid: replicating to multiple targets fails due to denied permission
Date: Fri, 06 Oct 2023 14:44:44 +0000
Message-ID: <259390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259390
X-GitHub-Login: datafoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When replicating to multiple targets at the same time, there can be failure due to permission denied.

```log
Fri 2023-10-06 15:15:01 CEST mymachine syncoid-target2-root.service[11737]: NEWEST SNAPSHOT: zfs-auto-snap_frequent-2023-10-06-13h15U
Fri 2023-10-06 15:15:01 CEST mymachine syncoid-target2-root.service[11737]: INFO: Sending oldest full snapshot rpool/root@zfs-auto-snap_hourly-2023-10-05-14h25U (~ 26.8 MB) to new target filesystem:
Fri 2023-10-06 15:15:05 CEST mymachine syncoid-target1-root.service[11738]: NEWEST SNAPSHOT: zfs-auto-snap_frequent-2023-10-06-13h15U
Fri 2023-10-06 15:15:05 CEST mymachine syncoid-target1-root.service[11738]: INFO: Sending oldest full snapshot rpool/root@zfs-auto-snap_hourly-2023-10-05-14h25U (~ 26.8 MB) to new target filesystem:
Fri 2023-10-06 15:15:17 CEST mymachine syncoid-target1-root.service[11738]: INFO: Updating new target filesystem with incremental rpool/root@zfs-auto-snap_hourly-2023-10-05-14h25U ... zfs-auto-snap_frequent-2023-10-06-13h15U (~ 143.1 MB):
Fri 2023-10-06 15:15:19 CEST mymachine syncoid-target2-root.service[11737]: INFO: Updating new target filesystem with incremental rpool/root@zfs-auto-snap_hourly-2023-10-05-14h25U ... zfs-auto-snap_frequent-2023-10-06-13h15U (~ 143.1 MB):
Fri 2023-10-06 15:16:17 CEST mymachine syncoid-target2-root.service[13349]: warning: cannot send 'rpool/root@zfs-auto-snap_hourly-2023-10-06-12h00U': permission denied
Fri 2023-10-06 15:16:17 CEST mymachine syncoid-target2-root.service[13349]: warning: cannot send 'rpool/root@zfs-auto-snap_frequent-2023-10-06-12h15U': permission denied
Fri 2023-10-06 15:16:17 CEST mymachine syncoid-target2-root.service[13349]: warning: cannot send 'rpool/root@zfs-auto-snap_frequent-2023-10-06-12h55U': permission denied
Fri 2023-10-06 15:16:17 CEST mymachine syncoid-target2-root.service[13349]: warning: cannot send 'rpool/root@zfs-auto-snap_frequent-2023-10-06-13h00U': permission denied
Fri 2023-10-06 15:16:17 CEST mymachine syncoid-target2-root.service[13349]: warning: cannot send 'rpool/root@zfs-auto-snap_hourly-2023-10-06-13h00U': permission denied
Fri 2023-10-06 15:16:17 CEST mymachine syncoid-target2-root.service[13349]: warning: cannot send 'rpool/root@zfs-auto-snap_frequent-2023-10-06-13h15U': permission denied
Fri 2023-10-06 15:16:24 CEST mymachine syncoid-target2-root.service[16153]: cannot hold: permission denied
Fri 2023-10-06 15:16:24 CEST mymachine syncoid-target2-root.service[11737]: WARNING:  zfs hold syncoid_target2_mymachine 'rpool/root'@'zfs-auto-snap_frequent-2023-10-06-13h15U' failed: 256 at /nix/store/lv607j5xz0pzyywfnrji93w7l3ya0fsx-sanoid-2.2.0/bin/.syncoid-wrapped line 921.
Fri 2023-10-06 15:16:24 CEST mymachine syncoid-target2-root.service[11933]: cannot hold snapshot 'tank1/data/backup-ext/myuser/mymachine/root@zfs-auto-snap_frequent-2023-10-06-13h15U': dataset does not exist
Fri 2023-10-06 15:16:24 CEST mymachine syncoid-target2-root.service[11737]: WARNING: ssh     -i /var/lib/syncoid/.ssh/target2/zfs-replication_ed25519 -S /tmp/syncoid-repl-mymachine@target2.example.com-1696598100-8282 repl-mymachine@target2.example.com ' zfs hold syncoid_target2_mymachine '"'"'tank1/data/backup-ext/myuser/mymachine/root'"'"'@'"'"'zfs-auto-snap_frequent-2023-10-06-13h15U'"'"'' failed: 256 at /nix/store/lv607j5xz0pzyywfnrji93w7l3ya0fsx-sanoid-2.2.0/bin/.syncoid-wrapped line 934.
```

After the replication for `target1` finishes, the `ExecStopPost =` is run to remove the ZFS permissions. This prevents the replication for `target2` to successfully run.

See:

https://github.com/NixOS/nixpkgs/blob/8a4c17493e5c39769f79117937c79e1c88de6729/nixos/modules/services/backup/syncoid.nix#L334

---
GitHub: https://github.com/NixOS/nixpkgs/issues/259390
