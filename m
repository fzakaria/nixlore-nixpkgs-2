From: "klemensn" <klemensn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: 22.11 GUI install on Pinebook Pro fails due to read-only efivarfs / bootctl SIGSEGV
Date: Fri, 03 Mar 2023 10:01:31 +0000
Message-ID: <219330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/219330
X-GitHub-Login: klemensn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
First installation attempt failed at the end due to `efivarfs` being mounted read-only, which I only briefly noted in the GUI installer's text log.

I pasted the logs but they are useless/lost due to https://github.com/NixOS/nixpkgs/issues/219326.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Pinebook Pro with latest tow-boot flashed to SPI
2. boot latest GNOME 22.11 .iso booted off SD-card
3. standard GUI install to eMMC as root disk without any manual setup

### Expected behavior
Installation finished without errors.

### Additional context
I retried the installation and successfully ran `mount -t efivarfs -o remount,rw /sys/firmware/efi/efivars`  prior to starting the GUI installation.

Installation failed again, this time with `bootctl` receiving `SIGSEGV`.
`coredumpctl list` is empty.

Inspecting the live system shows that the new installation is still mounted, so I manually ran
`nixos-install --verbose --root /tmp/calamares-root-...` which now hangs at
```
[...]
installing the boot loader...
setting up /etc...
Copied "/nix/store/[....]/systemd-bootaa64.efi" to "/boot/efi/EFI/systemd/systemd-bootaa64.efi".
Copied "/nix/store/[....]/systemd-bootaa64.efi" to "/boot/efi/EFI/BOOT/BOOTAA64.EFI".
Random seed file /boot/efi/loader/random-seed successfully written (32 bytes).
```

Nothing has been happening for 30 minutes, `top` shows `bootctl --esp-path=/boot/efi install` idling in `S` state.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/219330
