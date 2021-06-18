From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Should the `libvirtd` group actually be `libvirt` ?
Date: Fri, 18 Jun 2021 14:01:54 +0000
Message-ID: <127356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127356
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
A clear and concise description of what the bug is.

Every piece of documentation I find online about adding groups for access to libvirtd says to add the `libvirt` group but nixos uses the group name `libvirtd`

https://libvirt.org/git/?p=libvirt.git;a=commit;h=e94979e901517af9fdde358d7b7c92cc055dd50c

**To Reproduce**
Steps to reproduce the behavior:
1. `crc setup`
2. `INFO Checking if user is part of libvirt group`

**Expected behavior**
A clear and concise description of what you expected to happen.

There are tools that check you're in the `libvirt` group which in the case of nixos is `libvirtd`

If libvirt fully supports different group names then these tools should be fixed to account for that, however if it's only documented upstream with the group `libvirt` and 99.99% of distros go with `libvirt` I think it should match on nixos.

As a note I've found a mention of groups for libvirt/libvirtd on their wiki where it says ubuntu server uses `libvirtd`, however ubuntu server now seems to use `libvirt` for it's group since around release 16.10 (according to a StackOverflow user https://askubuntu.com/a/1102164) https://ubuntu.com/server/docs/virtualization-libvirt

https://wiki.libvirt.org/page/Failed_to_connect_to_the_hypervisor#Other_errors

**Screenshots**
If applicable, add screenshots to help explain your problem.

**Additional context**
Add any other context about the problem here.

**Notify maintainers**

@dasJ @jakobrs

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

 - system: `"x86_64-linux"`
 - host os: `Linux 5.12.9, NixOS, 21.11.20210610.432fc2d (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210601_5985b8b`
 - channels(root): `"home-manager, nixos-21.05pre282015.a73020b2a15, nixos-hardware"`
 - channels(jk): `""`
 - nixpkgs: `/nix/store/v13yb14bkddyc1rxlrna5j3441pyh0r8-source`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module: libvirtd
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/127356
