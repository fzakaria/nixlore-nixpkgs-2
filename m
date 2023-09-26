From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ZFS snapshot dir not accessible in non-root `neededForBoot` mounts
Date: Tue, 26 Sep 2023 20:59:01 +0000
Message-ID: <257505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/257505
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

ZFS provides a `<mountpoint>/.zfs/snapshot` directory that automounts snapshots for easy access. This does not work for non-root mounts that are `neededForBoot = true`.

### Steps to reproduce
```nix
{
  fileSystems = {
    "/" = { type = "zfs"; device = "rootpool/root"; };
    # Should `zfs set mountpoint=legacy rootpool/foo`
    "/foo" = { type = "zfs"; device = "rootpool/foo"; neededForBoot = true; };
  };
}
```
```
touch /foo/bar
zfs snapshot create rootpool/foo@test
ls /foo/.zfs/snapshot/test
```
### Expected behavior

Expected to find the snapshot files (e.g. `bar`) in `/foo/.zfs/snapshot/test`, but is empty.

### Additional context

- `/proc/spl/kstat/zfs/dbgmsg` contains lines like
   > zfs_ctldir.c:1109:zfsctl_snapshot_mount(): Unable to automount /.zfs/snapshot/test error=512

- This appears to be related to https://github.com/openzfs/zfs/issues/9461, however the dataset mounted at `/` does not exhibit this problem, only nested mounts.

- Removing `neededForBoot = true` resolves

- `mount -t zfs rootpool/foo -o remount` resolves.

### Notify maintainers

Unsure who…

### Metadata

Using recent nixos-unstable (e35dcc04a3853da485a396bdd332217d0ac9054f).
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.54, NixOS, 23.11 (Tapir), 23.11.20230922.e35dcc0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/257505
