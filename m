From: "CnTeng" <CnTeng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tpm_crb: probe of MSFT0101:00 failed with error 378
Date: Sat, 19 Aug 2023 10:51:08 +0000
Message-ID: <250166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/250166
X-GitHub-Login: CnTeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I use tpm + luks, but recently when the kernel updating to 6.4.11, the `tpm_crb` can't find `tpm` devices.
And, if I switch to old kernel like 6.1, it can't work too.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Use the latest unstable
2.
```nix
  boot = {
    kernelPackages = pkgs.linuxPackages_latest;
    initrd = {
      availableKernelModules = [
        "xhci_pci"
        "ahci"
        "nvme"
        "usbhid"
        "usb_storage"
        "sd_mod"
        "tpm"
        "tpm_tis"
        "tpm_crb"
      ];
      systemd.enable = true;
    };

    tmp.useTmpfs = true;
  };
```
### Expected behavior
`tpm` work correctly.

### Screenshots
![图片](https://github.com/NixOS/nixpkgs/assets/56501688/3cad3f0a-a2c7-4798-9a46-00c7391edcb1)
![图片](https://github.com/NixOS/nixpkgs/assets/56501688/fe4b2707-c65a-48d4-ae05-49bcd6c1dae8)

### Additional context
Add any other context about the problem here.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.4.11, NixOS, 23.11 (Tapir), 23.11pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - channels(yufei): `""`
 - nixpkgs: `/nix/store/5mj1vfslaf052b8s9nnbz31fb2l1qwdi-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/250166
