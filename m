From: "nagisa" <nagisa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: transmission: download directory creation on zfs filesystems prevents zfs from mounting
Date: Fri, 09 Oct 2020 10:58:48 +0000
Message-ID: <100074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100074
X-GitHub-Login: nagisa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

transmission creates the download directory in extremely early boot before zfs mounts the filesystems [here](https://github.com/NixOS/nixpkgs/blob/4da09d369baa2200edb9df27fe9c88453b0ea6cf/nixos/modules/services/torrent/transmission.nix#L149).

zfs then fails to mount a pool later with 

```
cannot mount '/somepool': directory is not empty
```

or something similar.

**To Reproduce**
Steps to reproduce the behavior:
1. use zfs, with secondary pools (from rootfs)
2. set transmission to use download directory in one of said secondary pools
3. boot the system.

**Expected behavior**
transmission should wait for zfs pools to be mounted before attempting any of its initialization actions (especially when I have something like

```
  systemd.services."transmission" = {
    requires = ["zfs-mount.service"];
    after = ["zfs-mount.service"];
  };
```

in my config.

**Notify maintainers**
@ju1m 

**Metadata**

 - system: `"x86_64-linux"`
 - host os: `Linux 5.7.19, NixOS, 21.03pre244817.fc3766140c4 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.7`
 - channels(root): `"nixos-21.03pre244817.fc3766140c4"`
 - channels(nagisa): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`


Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module: transmission
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/100074
