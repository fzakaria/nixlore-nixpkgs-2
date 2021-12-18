From: "randomnetcat" <randomnetcat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: "kvm version too old" when building disk image for aarch64
Date: Sat, 18 Dec 2021 04:24:33 +0000
Message-ID: <151157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151157
X-GitHub-Login: randomnetcat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When using `nixos/lib/make-disk-image.nix` for a nixpkgs with `system = "aarch64-linux"`, the build fails with the following last lines:
```
[    1.719357] NET: Registered protocol family 10
[    1.728039] Segment Routing with IPv6
[    1.728493] sit: IPv6, IPv4 and MPLS over IPv4 tunneling driver
[    1.738766] Btrfs loaded, crc32c=crc32c-generic
[    1.741102] Warning: unable to open an initial console.
[    1.742254] This architecture does not have kernel memory protection.
[    1.742308] Run /init as init process
[    1.799241] EXT4-fs (vda1): mounted filesystem with ordered data mode. Opts: 
[    2.136294] random: fast init done
[    9.636343] random: crng init done
[   81.723629] reboot: Restarting system
WARNING: Image format was not specified for 'nixos.raw' and probing guessed raw.
         Automatically detecting the format is dangerous for raw images, write operations on block 0 will be restricted.
         Specify the 'raw' format explicitly to remove the restrictions.
kvm version too old
.qemu-system-aarch64-wrapped: failed to initialize kvm: Function not implemented
error: builder for '/nix/store/mpwc4pjm0wjf5vqkqmlyh347f5jk32bf-nixos-disk-image.drv' failed with exit code 1;
```
### Steps To Reproduce

With `<nixpkgs>` referring to nixpkgs commit `a2e281f5770247855b85d70c43454ba5bff34613` (HEAD on `nixos-unstable` at the time of writing), the following reproduces the issue:
```
{ pkgs ? import <nixpkgs> { system = "aarch64-linux"; } }:

import (pkgs.path + "/nixos/lib/make-disk-image.nix") {
  inherit pkgs;
  inherit (pkgs) lib;

  config = (import (pkgs.path + "/nixos/lib/eval-config.nix") {
    system = "aarch64-linux";
    modules = [
      ({ pkgs, lib, ... }: {
        config = {
          boot.loader.grub.device = "/dev/sda";

          fileSystems = {
            "/" = {
              device = "/dev/vda1";
              fsType = "ext4";
            };
          };
        };
      })
    ];
  }).config;
}
```
### Expected behavior
The build succeeds, producing a disk image with a nixos installation.

### Screenshots
N/A

### Additional context
N/A

### Notify maintainers

@talyz appears to be the last person to touch this (I'm very sorry if you're the wrong person to notify)

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.84, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4`
 - channels(root): `""`
 - channels(randomcat): `""`
 - nixpkgs: `/run/active-nixpkgs-source`
```
(`/run/active-nixpkgs-source` is a symlink to `/nix/store/ydkfjk5v61jw0xvlzxcsfw7x59shzp4y-source`)

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
- "virtualisation/google-compute-image.nix"
- "virtualisation/hyperv-image.nix"
- "virtualisation/digital-ocean-image.nix"
- "virtualisation/azure-image.nix"
- "virtualisation/vmware-image.nix"
- "virtualisation/proxmox-image.nix
- "virtualisation/virtualbox-image.nix"
```
(I have not double checked that all of those modules are affected, but they are the ones that use `make-disk-image.nix`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/151157
