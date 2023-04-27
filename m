From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VM fails to boot correctly with additional drives via virtualisation.qemu.drives
Date: Thu, 27 Apr 2023 12:51:00 +0000
Message-ID: <228355.c1525641798@nixpkgs.nixlore.dev>
In-Reply-To: <228355@nixpkgs.nixlore.dev>
References: <228355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/228355#issuecomment-1525641798
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As an extra data point if I set `mountHostNixStore = false;` (introduced by you recently in [0df5257](https://github.com/NixOS/nixpkgs/commit/0df5257b8217dcbd43b195cc25e9fbc309017487)), then there is no store in the image and it fails to boot. Probably this is expected(?).
> 
> ```
> stage 2 init script (/mnt-root//nix/store/m1hp72p0m3fmqvp1gxd7gixrp2xdrjjp-nixos-system-nose-23.05.20230426.d6b863f/init) not found
> 
> An error occurred in stage 1 of the boot process, which must mount the
> root filesystem on `/mnt-root' and then start stage 2.  Press one
> of the following keys:
> 
>   r) to reboot immediately
>   *) to ignore the error and continue
> ```

Absolutely, if you don't have any store, you will met this.

Multiple options are possible:

- netbooting (store in the squashfs image)
- use a bootloader (store in the system image)
- use a nix store image
- mount host nix store
