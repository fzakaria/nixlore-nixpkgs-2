From: "yqmmm" <yqmmm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Wrong /etc/fstab order due to toposort in fileSystems
Date: Tue, 02 Nov 2021 07:11:35 +0000
Message-ID: <144198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/144198
X-GitHub-Login: yqmmm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

mergerfs is a unionfs that merged different filesystem together (logically). It depends on the actual underlying filesystems and needs to be mounted after the actual underlying filesystems.

On NixOS, I adds [mergerfs](https://github.com/trapexit/mergerfs/) to my fstab using `fileSystems` option.

However, in /etc/fstab, the mergerfs always appear before the actual filesystem.

### Steps To Reproduce
This is my fileSystems configuration:
```
fileSystems."/srv" =
  { label = "01";
    device = "/dev/disk/by-uuid/279044c5-dfe2-448e-98eb-4a7e91403640";
    fsType = "ext4";
  };

fileSystems."/srw" =
  { label = "00";
    device = "/dev/disk/by-uuid/5227801a-1d5d-4bde-bd20-1e53d3be3f14";
    fsType = "ext4";
  };

fileSystems."/mnt/waka" =
  { label="9";
    device = "/svr:/svw";
    fsType = "fuse.mergerfs";
    options = [
      "allow_other,use_ino,cache.files=partial,dropcacheonclose=true,category.create=mfs"
    ];
  };
```
I rebuild it and the fstab becomes:
```
 /svr:/svw /mnt/waka fuse.mergerfs allow_other,use_ino,cache.files=partial,dropcacheonclose=true,category.create=mfs 0 2
 /dev/disk/by-uuid/279044c5-dfe2-448e-98eb-4a7e91403640 /srv ext4 defaults 0 2
 /dev/disk/by-uuid/5227801a-1d5d-4bde-bd20-1e53d3be3f14 /srw ext4 defaults 0 2
```
This is problematic because as I said, mergerfs depends on the actual underlying filesystems and needs to be mounted after the actual underlying filesystems.

I dig into NixOS source code and find this when NixOS builds the /etc/tab:
https://github.com/NixOS/nixpkgs/blob/2ab832c051636f24f4aa09d466d3db7979bdf2b2/nixos/modules/tasks/filesystems.nix#L14

and the `fsBefore` did this:
https://github.com/NixOS/nixpkgs/blob/4e97bedf93d8bd35e12a5b99f66aaa811e74eb83/nixos/lib/utils.nix#L17-L40

So I figured the special `device` option of mergerfs that tricked this fsBefore, which means there is no way I can get the mergerfs entry to appear after the actual filesystem in /etc/fstab.

There also seems to be a `depends` option but somehow I cannot really use it. (Sorry, I'm still new to the nix language and how NixOS works).

### Expected behavior
A hack or a general solution to make the mergerfs appear after the actual filesystems in /etc/fstab.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.76, NixOS, 21.05.3980.f0869b1a2c0 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20211006_53e4794`
 - channels(root): `"nixos-21.05.3980.f0869b1a2c0, nixos-unstable-21.11pre326640.e544ee88fa4"`
 - channels(yqmmm): `"home-manager-21.05, nixos-unstable-21.11pre306621.439b1605227"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/144198
