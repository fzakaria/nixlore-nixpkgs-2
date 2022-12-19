From: "guilhermehas" <guilhermehas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nixos-generate-config does not generate keyboard driver
Date: Mon, 19 Dec 2022 01:20:56 +0000
Message-ID: <206791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/206791
X-GitHub-Login: guilhermehas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
This Reddit page explains well the problem: https://www.reddit.com/r/NixOS/comments/fvceeg/internal_keyboard_not_recognized_at_early_boot/

When generating the config for my laptop with `nixos-generate-config`, it does not generate the keyboard driver that I need to digit (unlock) Luks encryption.

For example, my `hardware-configuration.nix` laptop config file that works has these drivers:
```nix
boot.initrd.availableKernelModules =
  [ "xhci_pci" "ehci_pci" "ahci" "usbhid" "usb_storage" "sd_mod"
    "usbhid" "hid_generic" "hid_rmi" ];
```

However, the generated config file is this:
```nix
boot.initrd.availableKernelModules = [ "xhci_pci" "ehci_pci" "ahci" "usbhid" "usb_storage" "sd_mod"];
```

### Notify maintainers
@joachifm @edolstra @m-bdf @catap @roberth @Ma27

---
GitHub: https://github.com/NixOS/nixpkgs/issues/206791
