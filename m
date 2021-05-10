From: "faulesocke" <faulesocke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GRUB: Unable to decrypt luks2 partitions
Date: Mon, 10 May 2021 13:18:34 +0000
Message-ID: <122449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/122449
X-GitHub-Login: faulesocke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I installed nixos inside a VM with grub2. The entire '/' is inside lvm which itself is inside a luks2 encrypted container. In theory, grub 2.06-rc1 should be able to decrypt luks2 partitions. During installation I made sure that all keys are `pbkdf2` since argon2 is not yet supported by grub. However, grub seems to be unable to open the luks2 partition. When I `cryptsetup convert` the partition to luks1, everything just works as expected.

**To Reproduce**
Steps to reproduce the behavior:
1. Install nixos on encrypted `/` and `/boot`. I roughly followed this guide: https://gist.github.com/ladinu/bfebdd90a5afd45dec811296016b2a3f Also note the comments! **Make sure to use luks2!**
2. Reboot after installation
3. Watch grub failing with a generic error message

**Expected behavior**
The system should just be able to boot.

**Additional context**
Some parts of the configuration:
`configuration.nix`:
```nix
  boot.loader.grub.enable = true;
  boot.loader.grub.version = 2;
  boot.loader.grub.device = "/dev/sda";
  boot.loader.grub.enableCryptodisk = true;
```
`hardware-configuration.nix`:
```nix
  boot.initrd.luks.devices."root" = {
    device = "/dev/disk/by-uuid/23fd3941-934a-4573-b4a9-363bc627124d";
    preLVM = true;
    keyFile = "/volume.key";
    allowDiscards = true;
  };
  boot.initrd.secrets = {
    "volume.key" = "/boot/volume.key";
  };
```
**Notify maintainers**

@samueldr

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.32, NixOS, 21.05pre287202.123db833485 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: grub2
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/122449
