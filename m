From: "cmm" <cmm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Stuck with grub as the bootloader, contrary to configuration.nix
Date: Tue, 02 Mar 2021 11:02:16 +0000
Message-ID: <114827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114827
X-GitHub-Login: cmm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Unable to get rid of grub

**To Reproduce**
Steps to reproduce the behavior:
1. Set `boot.loader.systemd-boot=false` and `boot.loader.grub=true` (and configure it sensibly so it works, of course), `nixos-rebuild switch`.  The boot loader is now grub
2. Flip the settings around so now the bootloader is supposed to be `systemd-boot`.  `nixos-rebuild switch`.
3. Observe that the active bootloader is still grub -- which, due to the discrepancy between what nixos thinks and the reality, means that `nixos-rebuild switch` no longer actually switches (well, it does, but only until reboot)

**Expected behavior**
`nixos-rebuild switch` should [de]activate bootloaders according to the settings.

**Additional context**
It's a seemingly-normal and reasonably modern EFI minicomputer with a standard NixOS 20.09 on it (first installed 20.03, no installation tweaks that I remember), `boot` is its own `vfat` partition and has plenty of free space.  I think it was on the unstable channel for a little while, not sure.

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.100, NixOS, 20.09.3301.42809feaa9f (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(cmm): `"home-manager, nixpkgs-21.03pre268255.e5b478271ea"`
 - channels(root): `"nixos-20.09.3301.42809feaa9f, home-manager-20.03"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/114827
