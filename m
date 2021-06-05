From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: 21.05 `nixos-install` process does not work with `environment.systemPackages`
Date: Sat, 05 Jun 2021 22:18:42 +0000
Message-ID: <125860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/125860
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
https://github.com/samuela/nixos-up is a simple, completely automated install process for NixOS. The process works wonderfully with the 20.09 installer ISO, but something in the 21.05 ISO has broken it as reported here (https://github.com/samuela/nixos-up/issues/9). I've also been able to reproduce the issue.

I've consulted the NixOS manual, and the installation instructions do not seem to have changed between versions, which suggests to me that this is a regression.

**To Reproduce**
Either via nixos-up:
1. Set up a new virtual machine (both VMWare Fusion and VirtualBox are confirmed to have the issue)
2. Insert the 21.05 minimal installer ISO into the virtual CD drive.
3. Boot into the installer.
4. Run `sudo nix-shell https://github.com/samuela/nixos-up/archive/main.tar.gz`.
5. Note that the `nixos-install` step fails.

Alternatively,
1. Create GPT partition table: `parted /dev/XXX -- mklabel gpt`
2. Create boot partition with first 512MiB: `parted /dev/XXX -- mkpart ESP fat32 1MiB 512MiB`
3. Set the partition as bootable: `parted /dev/XXX -- set 1 esp on`
4. Create root partition after the boot partition: `parted /dev/XXX -- mkpart primary 512MiB 100%`
5. Format boot partition: `mkfs.fat -F 32 -n boot /dev/XXX1`
6. Format root partition: `mkfs.ext4 -L nixos /dev/XXX2`
7. `mount /dev/disk/by-label/nixos /mnt`
8. `mkdir -p /mnt/boot`
9. `mount /dev/disk/by-label/boot /mnt/boot`
10. `nixos-generate-config --root /mnt`
11. `nixos-install --no-root-passwd`

**Expected behavior**
The install to be successful.

**Screenshots**
https://user-images.githubusercontent.com/10327/120901852-14673e00-c5f2-11eb-845f-2ad18ec268ef.png

**Additional context**
Add any other context about the problem here.

**Notify maintainers**

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/125860
