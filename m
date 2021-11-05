From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/proxmox-image: init
Date: Fri, 05 Nov 2021 15:33:32 +0000
Message-ID: <144013.rc743765794@nixpkgs.nixlore.dev>
In-Reply-To: <144013.rc741762383@nixpkgs.nixlore.dev>
References: <144013@nixpkgs.nixlore.dev> <144013.rc741762383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144013#discussion_r743765794
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/proxmox-image.nix b/nixos/modules/virtualisation/proxmox-image.nix
> @@ -0,0 +1,165 @@
> [...]
> +          buildInputs = super.buildInputs ++ [ pkgs.libuuid ];
> +        });
> +      in
> +      ''
> +        ${vma}/bin/vma create vzdump-qemu-${cfg.filenameSuffix}.vma -c ${cfgFile "qemu-server.conf" (cfg.qemuConf // cfg.qemuExtraConf)}/qemu-server.conf drive-virtio0=$diskImage
> +        rm $diskImage
> +        ${pkgs.zstd}/bin/zstd vzdump-qemu-${cfg.filenameSuffix}.vma
> +        mv vzdump-qemu-${cfg.filenameSuffix}.vma.zst $out/

I don't want to force this change, but quoting is always needed IMO, unless you explicitely want word splitting. I know, it's a terrible default but it's the way shells work.

Btw, the Nix store path is usually something like `/nix/store`, but it's not a strict requirement: for example , people in HPC commonly have it under their home directory, which may contain spaces.
