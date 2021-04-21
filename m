From: "P-E-Meunier" <P-E-Meunier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [20.09, regression] LUKS2 password not accepted on boot
Date: Wed, 21 Apr 2021 19:40:03 +0000
Message-ID: <102665.c824308875@nixpkgs.nixlore.dev>
In-Reply-To: <102665@nixpkgs.nixlore.dev>
References: <102665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102665#issuecomment-824308875
X-GitHub-Login: P-E-Meunier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For what it's worth, I got a similar issue in the last two weeks, on the unstable channel (the bug was still on the channel yesterday): I would get messages of the form "could not load cipher" when my password was correct (and a normal rejection with an incorrect password).

Switching back to Linux 5.4 solved it (since I had deleted a few generations, that bug forced me to boot from a USB drive and reinstall NixOS). Here are the relevant lines from `/etc/nixos/hardware-configuration.nix`:

```
  boot.initrd.kernelModules = [ "nls_cp437" "vfat" "nls_iso8859_1" "xhci_pci" "ehci_pci" "ahci" "usb_storage" ];
  boot.initrd.luks.cryptoModules = [ "aes" "xts" "sha512" ];
  boot.kernelPackages = pkgs.linuxPackages_5_4;
```
