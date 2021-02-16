From: "ergose" <ergose@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: assertion (name' == name) failed at ... luksroot.nix:143:186
Date: Tue, 16 Feb 2021 20:49:06 +0000
Message-ID: <113337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113337
X-GitHub-Login: ergose
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Trying to install nixos with luks + lvm on a VM, but getting error on 20.09:
```assertion (name' == name) failed at /nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/system/boot/luksroot.nix:143:186```
Thinking it's a typo (' to be dropped?)

Steps:
1. Create a blank VM with EFI in Virtualbox and use the Minimal NixOS cd
2. In general, follow these steps: https://gist.github.com/martijnvermaat/76f2e24d0239470dd71050358b4d5134
3. Relevant config snippet:
```
boot.loader.systemd-boot.enable = true;
boot.loader.efi.canTouchEfiVariables = true;
boot.initrd.luks.devices.luksroot = {
    name = "root";
    device = "/dev/disk/by-uuid/(encrypted partition UUID, not volume)";  # sda2
    preLVM = true;
    allowDiscards = true;
};
```
4. ```nixos-install```

Expected:
Install to proceed as normal

Actual:
Error appears partway through install when it reaches luksroot.nix

**Notify maintainers**
@eyJhb - Pass this to a different maintainer if needed. Just saw you as last to edit the line.

Maintainer information:
Affects: nixos/modules/system/boot/luksroot.nix

---
GitHub: https://github.com/NixOS/nixpkgs/issues/113337
