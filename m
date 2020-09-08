From: "sareyko" <sareyko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-boot-builder fails to update systemd-boot
Date: Tue, 08 Sep 2020 08:22:03 +0000
Message-ID: <97427.c688705865@nixpkgs.nixlore.dev>
In-Reply-To: <97427@nixpkgs.nixlore.dev>
References: <97427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97427#issuecomment-688705865
X-GitHub-Login: sareyko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
% /nix/store/kmlzasz1lbkigpirk4vwyg14g206wq18-systemd-246/bin/bootctl --path=/boot --no-pager status
System:
     Firmware: UEFI 2.00 (Lenovo 0.5216)
  Secure Boot: disabled
   Setup Mode: user
 Boot into FW: not supported

Current Boot Loader:
      Product: systemd-boot 245
     Features: ✓ Boot counting
               ✓ Menu timeout control
               ✓ One-shot menu timeout control
               ✓ Default entry control
               ✓ One-shot entry control
               ✓ Support for XBOOTLDR partition
               ✓ Support for passing random seed to OS
               ✓ Boot loader sets ESP partition information
          ESP: /dev/disk/by-partuuid/313e233b-5a4b-4bfb-9ff0-7a811b3eda70
         File: └─/EFI/BOOT/BOOTX64.EFI

Random Seed:
 Passed to OS: no
 System Token: not set
       Exists: yes

Available Boot Loaders on ESP:
          ESP: /boot (/dev/disk/by-partuuid/313e233b-5a4b-4bfb-9ff0-7a811b3eda70)
         File: └─/EFI/systemd/systemd-bootx64.efi (systemd-boot 245)
         File: └─/EFI/BOOT/BOOTX64.EFI (systemd-boot 245)

Boot Loaders Listed in EFI Variables:
        Title: Linux Boot Manager
           ID: 0x0019
       Status: active, boot-order
    Partition: /dev/disk/by-partuuid/313e233b-5a4b-4bfb-9ff0-7a811b3eda70
         File: └─/EFI/systemd/systemd-bootx64.efi

Boot Loader Entries:
        $BOOT: /boot (/dev/disk/by-partuuid/313e233b-5a4b-4bfb-9ff0-7a811b3eda70)

Default Boot Loader Entry:
        title: NixOS (Generation 127 NixOS 20.09pre239318.c59ea8b8a0e, Linux Kernel 5.4.59, Built on 2020-08-31)
           id: nixos-generation-127.conf
       source: /boot/loader/entries/nixos-generation-127.conf
      version: Generation 127 NixOS 20.09pre239318.c59ea8b8a0e, Linux Kernel 5.4.59, Built on 2020-08-31
   machine-id: d4c43007a36d43d3b3a462d9c1957723
        linux: /efi/nixos/wzrwm681jk2w6pnl72m1lqfjap306mfw-linux-5.4.59-bzImage.efi
       initrd: /efi/nixos/khd5f3h8xs6m6z10vv0rmy71vrd1wcmm-initrd-linux-5.4.59-initrd.efi
      options: systemConfig=/nix/store/xd3nq6vqawspxilx0qx89ykg32g52yg2-nixos-system-george-20.09pre239318.c59ea8b8a0e init=/nix/store/xd3nq6vqawspxilx0qx89ykg32g52yg2-nixos-system-george-20.09pre239318.c59ea8b8a0e/init loglevel=4

% echo $?
1
```

The output for `bootctl status` from 245 is mostly the same except for the missing "Boot into FW: not supported" and a different exit status:

```
% /nix/store/kg0k2hrldivj2cfr57088nzj8zmvpr06-systemd-245.6/bin/bootctl --path=/boot --no-pager status
System:
     Firmware: UEFI 2.00 (Lenovo 0.5216)
  Secure Boot: disabled
   Setup Mode: user

Current Boot Loader:
      Product: systemd-boot 245
     Features: ✓ Boot counting
               ✓ Menu timeout control
               ✓ One-shot menu timeout control
               ✓ Default entry control
               ✓ One-shot entry control
               ✓ Support for XBOOTLDR partition
               ✓ Support for passing random seed to OS
               ✓ Boot loader sets ESP partition information
          ESP: /dev/disk/by-partuuid/313e233b-5a4b-4bfb-9ff0-7a811b3eda70
         File: └─/EFI/BOOT/BOOTX64.EFI

Random Seed:
 Passed to OS: no
 System Token: not set
       Exists: yes

Available Boot Loaders on ESP:
          ESP: /boot (/dev/disk/by-partuuid/313e233b-5a4b-4bfb-9ff0-7a811b3eda70)
         File: └─/EFI/systemd/systemd-bootx64.efi (systemd-boot 245)
         File: └─/EFI/BOOT/BOOTX64.EFI (systemd-boot 245)

Boot Loaders Listed in EFI Variables:
        Title: Linux Boot Manager
           ID: 0x0019
       Status: active, boot-order
    Partition: /dev/disk/by-partuuid/313e233b-5a4b-4bfb-9ff0-7a811b3eda70
         File: └─/EFI/systemd/systemd-bootx64.efi

Boot Loader Entries:
        $BOOT: /boot (/dev/disk/by-partuuid/313e233b-5a4b-4bfb-9ff0-7a811b3eda70)

Default Boot Loader Entry:
        title: NixOS (Generation 127 NixOS 20.09pre239318.c59ea8b8a0e, Linux Kernel 5.4.59, Built on 2020-08-31)
           id: nixos-generation-127.conf
       source: /boot/loader/entries/nixos-generation-127.conf
      version: Generation 127 NixOS 20.09pre239318.c59ea8b8a0e, Linux Kernel 5.4.59, Built on 2020-08-31
   machine-id: d4c43007a36d43d3b3a462d9c1957723
        linux: /efi/nixos/wzrwm681jk2w6pnl72m1lqfjap306mfw-linux-5.4.59-bzImage.efi
       initrd: /efi/nixos/khd5f3h8xs6m6z10vv0rmy71vrd1wcmm-initrd-linux-5.4.59-initrd.efi
      options: systemConfig=/nix/store/xd3nq6vqawspxilx0qx89ykg32g52yg2-nixos-system-george-20.09pre239318.c59ea8b8a0e init=/nix/store/xd3nq6vqawspxilx0qx89ykg32g52yg2-nixos-system-george-20.09pre239318.c59ea8b8a0e/init loglevel=4

% echo $?
0
```
