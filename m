From: "pshirshov" <pshirshov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos containers do not support cgroup hierarchy version customization and use v1/hybrid by default
Date: Tue, 01 Nov 2022 16:15:27 +0000
Message-ID: <199006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/199006
X-GitHub-Login: pshirshov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By default systemd-nspawn mounts "hybrid" hierarchy and systemd inside the container complains about tainted system: `systemd[1]: System is tainted: cgroupsv1`. Tools like podman and docker dislike that very much too.

I'm not an expert in that but from what I understand, v1 hierarchy is a potential security risk too.

There is a workaround for that though it's inconvenient and it's hard to find any documentation about that:
```
  systemd.services."container@name" = {
    environment = {
      SYSTEMD_NSPAWN_USE_CGNS = "0";
      SYSTEMD_NSPAWN_UNIFIED_HIERARCHY = "1";
    };
  };
```
I think it may be a good idea to introduce a new option `container.<name>.cgroups = v1 | v2 | hybrid` and set these variables accordingly.

It may also be a good idea to allow direct customization of the nspawn environment. There are at least these variables which affect it:
```
systemd-nspawn:

    $SYSTEMD_NSPAWN_UNIFIED_HIERARCHY=1 — if set, force systemd-nspawn into unified cgroup hierarchy mode.

    $SYSTEMD_NSPAWN_API_VFS_WRITABLE=1 — if set, make /sys/, /proc/sys/, and friends writable in the container. If set to “network”, leave only /proc/sys/net/ writable.

    $SYSTEMD_NSPAWN_CONTAINER_SERVICE=… — override the “service” name nspawn uses to register with machined. If unset defaults to “nspawn”, but with this variable may be set to any other value.

    $SYSTEMD_NSPAWN_USE_CGNS=0 — if set, do not use cgroup namespacing, even if it is available.

    $SYSTEMD_NSPAWN_LOCK=0 — if set, do not lock container images when running.

    $SYSTEMD_NSPAWN_TMPFS_TMP=0 — if set, do not overmount /tmp/ in the container with a tmpfs, but leave the directory from the image in place.

    $SYSTEMD_SUPPRESS_SYNC=1 — if set, all disk synchronization syscalls are blocked to the container payload (e.g. sync(), fsync(), syncfs(), …) and the O_SYNC/O_DSYNC flags are made unavailable to open() and friends. This is equivalent to passing --suppress-sync=yes on the systemd-nspawn command line.

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/199006
