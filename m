From: "robertosw" <robertosw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Virtualising AArch64 with UEFI - virt-manager complains about insufficient block storage
Date: Mon, 03 Jun 2024 19:25:15 +0000
Message-ID: <175202.c2145955437@nixpkgs.nixlore.dev>
In-Reply-To: <175202@nixpkgs.nixlore.dev>
References: <175202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175202#issuecomment-2145955437
X-GitHub-Login: robertosw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just in case anyone else has the same problem, make sure to have
> 
> ```nix
> virtualisation.libvirtd.qemu.ovmf.packages = [
>   pkgs.pkgsCross.aarch64-multiplatform.OVMF.fd # AAVMF
>   pkgs.OVMF.fd
> ];
> ```
> 
> and not just ovmf.fd. The broken symlink for aavmf will probably still be there, but virt-manager won't complain about missing efi binaries and use the correct store path instead. Hope it helps :)

The AAVMF package also solved this issue for me, even though I already had `OVMFFull` installed. Thanks alot 👍🏼 

However this only solved my problems with qemu + virtmanager, but an aarch64 docker container, emulated by qemu, still does not work. Could this be related?
