From: "PAI5REECHO" <PAI5REECHO@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: systemd-boot fails with USB storage devices attached (Buffer Too Small)
Date: Thu, 05 May 2022 06:10:45 +0000
Message-ID: <171625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171625
X-GitHub-Login: PAI5REECHO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I have a Raspberry Pi Pico connected to my computer. Whenever I boot my machine with it connected it fails with:
```
EFI stub: Loaded initrd from command line option
EFI stub: ERROR: exit_boot() failed!
EFI stub: ERROR: efi_main() failed!
Failed to execute NixOS (Generation 18 NixOS 22.05.20220426.e10da1c, Linux Kernel 5.17.1, Built on 2022-04-30) (\efi\nixos\vlmmyb9ji2fxnqzfmd0rmzvpfn21j9ny-linux-5.17.1-bzImage.efi): Buffer Too Small
```
This also happened with a USB flashdrive before so I'm assuming it has something to do with USB storage devices.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Keep Raspberry Pi Pico connected to computer and boot
2. Enter latest boot entry and observe error

### Expected behavior
Should be able to boot without any issue or having to temporarily unconnect the Raspberry Pi Pico

### Additional context
If I unplug the Raspberry Pi Pico and boot then plug it back in after the boot sequence starts it works fine (which I've been having to do every time I turn my computer on). At first I didn't know why I couldn't boot, I figured out it had to do with attached USB devices once I read this: https://bbs.archlinux.org/viewtopic.php?id=275588#p2031700

### Notify maintainers
@flokli @kloenk @mic92

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.17.1, NixOS, 22.05 (Quokka), 22.05.20220426.e10da1c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.9.0pre20220428_4bb111c`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/171625
