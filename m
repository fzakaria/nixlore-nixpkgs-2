From: "cauwu" <cauwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-boot fails with USB storage devices attached (Buffer Too Small)
Date: Mon, 22 Apr 2024 00:22:40 +0000
Message-ID: <171625.c2068283656@nixpkgs.nixlore.dev>
In-Reply-To: <171625@nixpkgs.nixlore.dev>
References: <171625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171625#issuecomment-2068283656
X-GitHub-Login: cauwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I managed to fix this problem by adding the `xhci_pci` kernel module to `boot.kernelModules` in `hardware-configuration.nix`
```
boot.kernelModules = [ "xhci_pci" ... ]
```
The problem was that while your `boot.initrd.availableKernelModules` probably has `xhci_pci` in it, that module isn't used by the second stage of the bootloader after `initrd` is destroyed.
`xhci_pci` is USB support. I have a mouse that has a Raspberry Pi chip in it, and it was plugged into a USB3 port. With help from a friend, our guess is that if you plug the Raspberry Pi into a USB2 port, it might work. Otherwise, give `xhci_pci` to your bootloader.
