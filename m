From: "volisoft" <volisoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-boot: nixos-rebuild switch fails with non-zero exit status
Date: Fri, 22 Apr 2022 15:33:43 +0000
Message-ID: <169693.c1106630597@nixpkgs.nixlore.dev>
In-Reply-To: <169693@nixpkgs.nixlore.dev>
References: <169693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169693#issuecomment-1106630597
X-GitHub-Login: volisoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

May be a permission setup. It does work with sudo. However, I run `switch` command with sudo as well, but it still fails.
Here's there `bootctl` commands output with sudo:
 ```console
[user@system:~]$ sudo bootctl status --no-variables
System:
     Firmware: UEFI 2.70 (EDK II 1.00)
  Secure Boot: disabled
   Setup Mode: user
 TPM2 Support: no
 Boot into FW: supported

Current Boot Loader:
      Product: systemd-boot 249.7
     Features: ✓ Boot counting
               ✓ Menu timeout control
               ✓ One-shot menu timeout control
               ✓ Default entry control
               ✓ One-shot entry control
               ✓ Support for XBOOTLDR partition
               ✓ Support for passing random seed to OS
               ✓ Boot loader sets ESP information
          ESP: /dev/disk/by-partuuid/bdd476a4-8770-4e2f-8ec3-913e47fdf753
         File: └─/EFI/systemd/systemd-bootaa64.efi

Random Seed:
 Passed to OS: no
 System Token: not set
       Exists: yes

Available Boot Loaders on ESP:
          ESP: /boot (/dev/disk/by-partuuid/bdd476a4-8770-4e2f-8ec3-913e47fdf753)
         File: └─/EFI/systemd/systemd-bootaa64.efi (systemd-boot 249.7)
         File: └─/EFI/BOOT/BOOTAA64.EFI (systemd-boot 249.7)

Boot Loaders Listed in EFI Variables:
        Title: Linux Boot Manager
           ID: 0x0004
       Status: active, boot-order
    Partition: /dev/disk/by-partuuid/bdd476a4-8770-4e2f-8ec3-913e47fdf753
         File: └─/EFI/systemd/systemd-bootaa64.efi

Boot Loader Entries:
        $BOOT: /boot (/dev/disk/by-partuuid/bdd476a4-8770-4e2f-8ec3-913e47fdf753)

Default Boot Loader Entry:
        title: NixOS (Generation 54 NixOS 22.05.20220109.8928525, Linux Kernel 5.15.13, Built on 2022-04-22)
           id: nixos-generation-54.conf
       source: /boot/loader/entries/nixos-generation-54.conf
      version: Generation 54 NixOS 22.05.20220109.8928525, Linux Kernel 5.15.13, Built on 2022-04-22
   machine-id: a1d2389f6ae3486fa5dac1d639e62d29
        linux: /efi/nixos/zrqzpn9q5m45ah0i6psd2g79hsh0q431-linux-5.15.13-Image.efi
       initrd: /efi/nixos/zr53q3rzfc92gv2afz58rwfjvrdj993v-initrd-linux-5.15.13-initrd.efi
      options: init=/nix/store/8ama4mxlvbjrirkxiz1q0qm8karj4iz5-nixos-system-devbox-22.05.20220109.8928525/init console=tty0 loglevel=4


[user@system:~]$ sudo bootctl --path /boot status; echo $?
System:
     Firmware: UEFI 2.70 (EDK II 1.00)
  Secure Boot: disabled
   Setup Mode: user
 TPM2 Support: no
 Boot into FW: supported

Current Boot Loader:
      Product: systemd-boot 249.7
     Features: ✓ Boot counting
               ✓ Menu timeout control
               ✓ One-shot menu timeout control
               ✓ Default entry control
               ✓ One-shot entry control
               ✓ Support for XBOOTLDR partition
               ✓ Support for passing random seed to OS
               ✓ Boot loader sets ESP information
          ESP: /dev/disk/by-partuuid/bdd476a4-8770-4e2f-8ec3-913e47fdf753
         File: └─/EFI/systemd/systemd-bootaa64.efi

Random Seed:
 Passed to OS: no
 System Token: not set
       Exists: yes

Available Boot Loaders on ESP:
          ESP: /boot (/dev/disk/by-partuuid/bdd476a4-8770-4e2f-8ec3-913e47fdf753)
         File: └─/EFI/systemd/systemd-bootaa64.efi (systemd-boot 249.7)
         File: └─/EFI/BOOT/BOOTAA64.EFI (systemd-boot 249.7)

Boot Loaders Listed in EFI Variables:
        Title: Linux Boot Manager
           ID: 0x0004
       Status: active, boot-order
    Partition: /dev/disk/by-partuuid/bdd476a4-8770-4e2f-8ec3-913e47fdf753
         File: └─/EFI/systemd/systemd-bootaa64.efi

Boot Loader Entries:
        $BOOT: /boot (/dev/disk/by-partuuid/bdd476a4-8770-4e2f-8ec3-913e47fdf753)

Default Boot Loader Entry:
        title: NixOS (Generation 54 NixOS 22.05.20220109.8928525, Linux Kernel 5.15.13, Built on 2022-04-22)
           id: nixos-generation-54.conf
       source: /boot/loader/entries/nixos-generation-54.conf
      version: Generation 54 NixOS 22.05.20220109.8928525, Linux Kernel 5.15.13, Built on 2022-04-22
   machine-id: a1d2389f6ae3486fa5dac1d639e62d29
        linux: /efi/nixos/zrqzpn9q5m45ah0i6psd2g79hsh0q431-linux-5.15.13-Image.efi
       initrd: /efi/nixos/zr53q3rzfc92gv2afz58rwfjvrdj993v-initrd-linux-5.15.13-initrd.efi
      options: init=/nix/store/8ama4mxlvbjrirkxiz1q0qm8karj4iz5-nixos-system-devbox-22.05.20220109.8928525/init console=tty0 loglevel=4
0

```
