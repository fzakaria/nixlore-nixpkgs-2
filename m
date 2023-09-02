From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: qemu-ovmf: broken symlink for `OVMF_*.fd` on `aarch64-linux`
Date: Sat, 02 Sep 2023 11:39:12 +0000
Message-ID: <252927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/252927
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Description
The symlinks for `/run/libvirt/nix-ovmf/OVMF_*.fd` are broken when using `aarch64-linux`.
```bash
$ ls -lh /run/libvirt/nix-ovmf
total 0
lrwxrwxrwx 1 root root 70 Sep  2 16:36 AAVMF_CODE.fd -> /nix/store/pbsqw1iwkrcwqbi8ja9klqzwkw0g60av-qemu-ovmf/FV/AAVMF_CODE.fd
lrwxrwxrwx 1 root root 70 Sep  2 16:36 AAVMF_VARS.fd -> /nix/store/pbsqw1iwkrcwqbi8ja9klqzwkw0g60av-qemu-ovmf/FV/AAVMF_VARS.fd
lrwxrwxrwx 1 root root 69 Sep  2 16:36 OVMF_CODE.fd -> /nix/store/pbsqw1iwkrcwqbi8ja9klqzwkw0g60av-qemu-ovmf/FV/OVMF_CODE.fd
lrwxrwxrwx 1 root root 69 Sep  2 16:36 OVMF_VARS.fd -> /nix/store/pbsqw1iwkrcwqbi8ja9klqzwkw0g60av-qemu-ovmf/FV/OVMF_VARS.fd


$ file /nix/store/pbsqw1iwkrcwqbi8ja9klqzwkw0g60av-qemu-ovmf/FV/AAVMF_CODE.fd
/nix/store/pbsqw1iwkrcwqbi8ja9klqzwkw0g60av-qemu-ovmf/FV/AAVMF_CODE.fd: TTComp archive data, binary, 1K dictionary

$ file /nix/store/pbsqw1iwkrcwqbi8ja9klqzwkw0g60av-qemu-ovmf/FV/AAVMF_VARS.fd
/nix/store/pbsqw1iwkrcwqbi8ja9klqzwkw0g60av-qemu-ovmf/FV/AAVMF_VARS.fd: data

$ file /nix/store/pbsqw1iwkrcwqbi8ja9klqzwkw0g60av-qemu-ovmf/FV/OVMF_CODE.fd
/nix/store/pbsqw1iwkrcwqbi8ja9klqzwkw0g60av-qemu-ovmf/FV/OVMF_CODE.fd: cannot open `/nix/store/pbsqw1iwkrcwqbi8ja9klqzwkw0g60av-qemu-ovmf/FV/OVMF_CODE.fd' (No such file or directory)

$ file /nix/store/pbsqw1iwkrcwqbi8ja9klqzwkw0g60av-qemu-ovmf/FV/OVMF_VARS.fd
/nix/store/pbsqw1iwkrcwqbi8ja9klqzwkw0g60av-qemu-ovmf/FV/OVMF_VARS.fd: cannot open `/nix/store/pbsqw1iwkrcwqbi8ja9klqzwkw0g60av-qemu-ovmf/FV/OVMF_VARS.fd' (No such file or directory)
```
### Steps To Reproduce
I apologize but I have literally no idea why `qemu-ovmf` is installed. However, I can ponder why.
```bash
$ nix-store --query --referrers /nix/store/pbsqw1iwkrcwqbi8ja9klqzwkw0g60av-qemu-ovmf
/nix/store/wrl6f1wkw08cfzpy7gbvl791kc8swmq3-unit-script-libvirtd-config-start
```
In my NixOS configuration, I have `virtualisation.libvirtd.enable` set to `true` and if that is enabled, then `virtualisation.libvirtd.qemu.ovmf.enable` defaults to `true`. This is probably what is installing `qemu-ovmf`.

### Expected behavior
Pedantically speaking, I just expect the symlink to resolve. :)

I don't much care if (on ARM64) `/run/libvirt/nix-ovmf/OVMF_CODE.fd` resolves to `/nix/store/<hash>-qemu-ovmf/FV/OVMF_CODE.fd` or even `/nix/store/<hash>-qemu-ovmf/FV/AAVMF_CODE.fd`. This is really the maintainer's call.

### Notify maintainers
@adamcstephens @raitobezarius

### Metadata

In case one wants to look at my NixOS config: [gitlab.com:thefossguy/prathams-nixos](https://gitlab.com/thefossguy/prathams-nixos/-/tree/58874930169f691ac567270fcbc0b39aa6c094ce)
```console
[pratham@mahadev:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-linux"`
 - host os: `Linux 6.1.47, NixOS, 23.05 (Stoat), 23.05.3103.841889913dfd`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.5`
 - channels(root): `"nixos-23.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/252927
