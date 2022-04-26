From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos.tests.installer.lvm.x86_64-linux fails on hydra
Date: Tue, 26 Apr 2022 21:36:49 +0000
Message-ID: <170510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170510
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://hydra.nixos.org/build/174875086

Currently blocking nixpkgs-unstable-small

To reproduce: check out nixpkgs cef053 and `nix-build '<nixpkgs/nixos/tests/installer.nix>' -A lvm` (haven't tested myself yet)
```
machine: must succeed: nixos-install < /dev/null >&2
machine # copying channel...
machine # [  928.783595] systemd[1]: Starting Cleanup of Temporary Directories...
machine # [  930.254457] systemd[1]: systemd-tmpfiles-clean.service: Deactivated successfully.
machine # [  930.255433] systemd[1]: Finished Cleanup of Temporary Directories.
machine # building the configuration in /mnt/etc/nixos/configuration.nix...
machine # error: undefined variable 'boot'
machine # 
machine #        at /nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/tasks/filesystems/xfs.nix:18:57:
machine # 
machine #            17|
machine #            18|     boot.initrd.extraUtilsCommands = mkIf (inInitrd && !boot.initrd.systemd.enable)
machine #              |                                                         ^
machine #            19|       ''
machine # (use '--show-trace' to show detailed location information)
machine: output: 
Test "Perform the installation" failed with error: "command `nixos-install < /dev/null >&2` failed (exit code 1)"
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/170510
