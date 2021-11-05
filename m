From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/proxmox-image: init
Date: Fri, 05 Nov 2021 17:26:57 +0000
Message-ID: <144013.rc743852156@nixpkgs.nixlore.dev>
In-Reply-To: <144013.rc741762383@nixpkgs.nixlore.dev>
References: <144013@nixpkgs.nixlore.dev> <144013.rc741762383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144013#discussion_r743852156
X-GitHub-Login: illustris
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

People int he HPC community use nix from their home directories containing spaces? That is impressive given
1. [Running nix with non-standard store paths](https://github.com/NixOS/nix/issues/1971) is an open issue, and the best hack available involves rebuilding everything 
and more importantly,
2. Bootstrap tools, one of the most basic requirement for running nix builds, [will fail if your store path has spaces](https://asciinema.org/a/mjGIwgbtU52KYaxQjEDGgSWjj) because of this line: https://github.com/NixOS/nixpkgs/blob/354ff094e42e16055d4b2a3624c2928d7fc02bd4/pkgs/stdenv/linux/bootstrap-tools/scripts/unpack-bootstrap-tools.sh#L3
