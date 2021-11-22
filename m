From: "tadfisher" <tadfisher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fwupd cannot find fwupd-efi payload
Date: Mon, 22 Nov 2021 20:13:05 +0000
Message-ID: <147040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147040
X-GitHub-Login: tadfisher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Attempted to update the firmware for a Thinkpad P14s Gen 1:
```console
$ sudo fwupdmgr update
Devices with no available firmware updates: 
 • USB2.0 Hub
 • USB2.0 Hub
 • USB3.0 Hub
 • Integrated Camera
 • UEFI Device Firmware
 • UEFI Device Firmware
 • UEFI Device Firmware
 • UEFI Device Firmware
 • UEFI Device Firmware
 • UEFI dbx
 • USB3.0 Hub
Devices with the latest available firmware version:
 • SAMSUNG MZVLB512HBJQ-000L7
╔══════════════════════════════════════════════════════════════════════════════╗
║ Upgrade System Firmware from 0.1.34 to 0.1.35?                               ║
╠══════════════════════════════════════════════════════════════════════════════╣
║ The computer will be restarted automatically after updating BIOS completely  ║
║ . Do NOT turn  off your computer or remove the AC adaptor while update is    ║
║ in progress.                                                                 ║
║                                                                              ║
║ • Fixed an issue that Linux Ctrl keys not working in GRUB issue.             ║
║ • Fixed an issue that PBA timeout will 1 time*60s when user does nothing     ║
║ in the POST interface.                                                       ║
║                                                                              ║
║ 20Y10019US must remain plugged into a power source for the duration of the   ║
║ update to avoid damage.                                                      ║
╚══════════════════════════════════════════════════════════════════════════════╝

Perform operation? [Y|n]: 
Downloading…             [***************************************]
Decompressing…           [***************************************]
Authenticating…          [***************************************]
Authenticating…          [***************************************]
/nix/store/hqd9hrasrdxyikrj5msclvxrvlf6104z-fwupd-1.7.1/libexec/fwupd/efi/fwupdx64.efi cannot be found
```
Should `fwupd-efi` be linked into the `fwupd` output, or is there another config setting in the `fwupd` build?

### Notify maintainers

@jtojnar

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.2, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.5pre20211007_844dd90`
 - nixpkgs: `/nix/store/wkavyf1xaqkpw8f74wig2h18f3mlr862-source`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: fwupd
# a list of nixos modules affected by the problem
module: fwupd
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/147040
