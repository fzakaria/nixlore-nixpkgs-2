From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: enabling virtualisation.useBootLoader causes the VM to hang
Date: Sun, 25 Jun 2023 14:48:45 +0000
Message-ID: <200810.c1606119401@nixpkgs.nixlore.dev>
In-Reply-To: <200810@nixpkgs.nixlore.dev>
References: <200810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/200810#issuecomment-1606119401
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, this is an interaction with `"${nixpkgs}/nixos/modules/installer/cd-dvd/installation-cd-minimal.nix"` which sets `boot.loader.grub.enable = false;`. Thus, the bootloader is not installed as it normally would be on the disk image.

There are many weird quirks of both the installer as well as the QEMU module, so I that I would argue that they are not really compatible. However, you can make them work by forcibly enabling Grub with `boot.loader.grub.enable = lib.mkForce true;`. However, be aware that the result will most likely not be what you expect.

Also, if you use `useBootLoader` and `graphics = false` you will not automatically get serial output in your VM. You need to set them correct kernel commandine yourself  with `boot.kernelParams = [ "console=ttyS0" ];`. The QEMU module only takes care of this when direct booting.
