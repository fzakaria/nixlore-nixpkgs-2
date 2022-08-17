From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/libvirt: Unable to find a satisfying virtiofsd
Date: Wed, 17 Aug 2022 08:29:58 +0000
Message-ID: <187078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/187078
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
libvirt fails to start KVM domains when a virtiofs filesystem is present.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Enable libvirtd
2. Run `virt-install -n scratch --connect qemu:///system --os-variant nixos-unstable --memory 1536 --memorybacking=access.mode=shared --disk none --import --filesystem /nix/store/,nix-store,driver.type=virtiofs`
3. `ERROR    operation failed: Unable to find a satisfying virtiofsd`

### Expected behavior
It should "just work" for good UX

### Additional context
This probably requires patching libvirt. I don't understand the codebase enough to do so.

I tried upgrading [libvirt to 8.5.0,](https://github.com/lourkeur/distro/commit/e97a3dcd9b2b06703e1da4391460a2d181de8210) it doesn't seem to change anything.

There is a workaround:

> Maintaining `<binary path='/run/current-system/sw/bin/virtiofsd' xattr='on'>` through all XML's seems ugly

_Originally posted by @kvtb in https://github.com/NixOS/nixpkgs/issues/113172#issuecomment-1114183820_

### Notify maintainers

@fpletz @globin @lovesegfault @Kranzes

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.59, NixOS, 22.05 (Quokka), 22.05.20220815.3d47bba`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - nixpkgs: `/etc/nix/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/187078
