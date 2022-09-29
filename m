From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/systems/default.nix: add efiArch suffixes
Date: Thu, 29 Sep 2022 10:14:56 +0000
Message-ID: <193175.c1262069035@nixpkgs.nixlore.dev>
In-Reply-To: <193175@nixpkgs.nixlore.dev>
References: <193175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193175#issuecomment-1262069035
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke eval, blocking the channels https://hydra.nixos.org/jobset/nixos/unstable-small#tabs-errors

```
{UNKNOWN}: aggregate job ‘tested’ failed with the error: nixos.tests.boot.biosCdrom.x86_64-linux: error: undefined variable 'targetArch'

       at /nix/store/k38k0x7adns7glmv4z6iw7gshrg1xxc4-source/nixos/modules/installer/cd-dvd/iso-image.nix:275:117:

          274|     # probe for devices, even with --skip-fs-probe.
          275|     grub-mkimage --directory=${grubPkgs.grub2_efi}/lib/grub/${grubPkgs.grub2_efi.grubTarget} -o $out/EFI/boot/boot${targetArch}.efi -p /EFI/boot -O ${grubPkgs.grub2_efi.grubTarget} \
             |                                                                                                                     ^
          276|       $MODULES
nixos.iso_minimal.x86_64-linux: error: undefined variable 'targetArch'

       at /nix/store/k38k0x7adns7glmv4z6iw7gshrg1xxc4-source/nixos/modules/installer/cd-dvd/iso-image.nix:275:117:

          274|     # probe for devices, even with --skip-fs-probe.
          275|     grub-mkimage --directory=${grubPkgs.grub2_efi}/lib/grub/${grubPkgs.grub2_efi.grubTarget} -o $out/EFI/boot/boot${targetArch}.efi -p /EFI/boot -O ${grubPkgs.grub2_efi.grubTarget} \
             |                                                                                                                     ^
          276|       $MODULES
 at /nix/store/yi625cadgqpikk21cys15minw5ppz9zq-hydra-perl-deps/lib/perl5/site_perl/5.34.1/Catalyst/Model/DBIC/Schema.pm line 526
```
