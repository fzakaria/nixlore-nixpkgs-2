From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Debug option for GVfs
Date: Sat, 08 Jul 2023 13:02:06 +0000
Message-ID: <242278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/242278
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

GVfs works unreliable for me and i want to debug the issue (https://github.com/darktable-org/darktable/issues/14806).

The official debugging instructions don't work on NixOS.

https://wiki.gnome.org/Projects/gvfs/debugging

```
[davidak@gaming:~]$ pkill gvfs; pkill nautilus

[davidak@gaming:~]$ GVFS_SMB_DEBUG=10 GVFS_DEBUG=1 $(find /usr/lib* -name gvfsd 2>/dev/null) --replace 2>&1 | tee gvfsd.log
--replace: command not found
```

It does not find the daemon binary and probably also not the configuration.

@jtojnar did enable "debug info" for gvfs in https://github.com/NixOS/nixpkgs/pull/207715, but i don't know how that would be used.

A user friendly solution would be having a `services.gvfs.debug` option and `services.gvfs.environment` for additional flags like `GVFS_SMB_DEBUG=10`.

https://wiki.gnome.org/Projects/gvfs/doc#Environment_variables

As a workaround, this seem to help:

```
  # debug gvfs
  systemd.user.services.gvfs-daemon.environment = {
    GVFS_DEBUG = "1";
    GVFS_DEBUG_FUSE = "1";
    GVFS_SMB_DEBUG = "10";
  };
```

See log:

`journalctl --user -u gvfs-daemon.service -f`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/242278
