From: "chuangzhu" <chuangzhu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot chroot to a different CPU architecture using `boot.binfmt.emulatedSystems`
Date: Wed, 16 Feb 2022 09:18:17 +0000
Message-ID: <160300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160300
X-GitHub-Login: chuangzhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Chroot to a guest system rootfs of a different CPU architecture fails. Reporting `/bin/bash: No such file or directory`.

### Steps To Reproduce

1. Add `boot.binfmt.emulatedSystems = [ "aarch64-linux" ]` to the host's configuration and rebuild.
2. Fetch the tarball of a guest system for a different arch (Gentoo arm64 here):

   ```shellsession
   [root@nixos-x86_64]# mkdir -p /mnt/gentoo-arm64 && cd /mnt/gentoo-arm64
   [root@nixos-x86_64]# curl -LO https://bouncer.gentoo.org/fetch/root/all/releases/arm64/autobuilds/20220213T235221Z/stage3-arm64-systemd-20220213T235221Z.tar.xz
   ```
3. Extract the tarball and try to chroot into it:

   ```shellsession
   [root@nixos-x86_64]# tar xf stage3-arm64-systemd-20220213T235221Z.tar.xz
   [root@nixos-x86_64]# chroot /mnt/gentoo-arm64/ /bin/bash
   chroot: failed to run command ‘/bin/bash’: No such file or directory
   [root@nixos-x86_64]# systemd-nspawn -D /mnt/gentoo-arm64 -M gentoo-arm64
   Spawning container gentoo-arm64 on /mnt/gentoo-arm64.
   Press ^] three times within 1s to kill container.
   execv(/bin/bash, /bin/sh) failed: No such file or directory
   Container gentoo-arm64 failed with error code 1.
   ```
### Expected behavior

Qemu correctly interprets `/mnt/gentoo-amd64/bin/bash` and execute it.

### Additional context

Manually executing dynamic link loader on the bash executable under the guest rootfs works
```shellsession
[root@nixos-x86_64]# LD_LIBRARY_PATH=/mnt/gentoo-arm64/lib64 /mnt/gentoo-arm64/lib64/ld-linux-aarch64.so.1 /mnt/gentoo-arm64/bin/bash
bash-5.1# 
```
Chroot to a guest rootfs of the same arch with the host works:
```shellsession
[root@nixos-x86_64]# mkdir -p /mnt/gentoo-amd64 && cd /mnt/gentoo-amd64
[root@nixos-x86_64]# curl -O https://bouncer.gentoo.org/fetch/root/all/releases/amd64/autobuilds/20220214T095322Z/stage3-amd64-systemd-20220214T095322Z.tar.xz
[root@nixos-x86_64]# tar xf stage3-amd64-systemd-20220214T095322Z.tar.xz 
[root@nixos-x86_64]# systemd-nspawn -D /mnt/gentoo-amd64/ -M gentoo-amd64
Spawning container gentoo-amd64 on /mnt/gentoo-amd64.
Press ^] three times within 1s to kill container.
gentoo-amd64 ~ # 
```
### Notify maintainers

@matthewbauer @shlevy @zhaofengli @polykernel @flokli

### Metadata
```console
[root@nixos-x86_64]# nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.99, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.6.0`
 - channels(root): `"nixos"`
 - channels(chuang): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/160300
