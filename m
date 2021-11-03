From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/proxmox-image: init
Date: Wed, 03 Nov 2021 09:51:31 +0000
Message-ID: <144013.rc741762383@nixpkgs.nixlore.dev>
In-Reply-To: <144013.patch.9c3ce249708e@nixpkgs.nixlore.dev>
References: <144013@nixpkgs.nixlore.dev> <144013.patch.9c3ce249708e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144013#discussion_r741762383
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

```suggestion
        ${vma}/bin/vma create "vzdump-qemu-${cfg.filenameSuffix}.vma" \
          -c "${cfgFile "qemu-server.conf" (cfg.qemuConf // cfg.qemuExtraConf)}/qemu-server.conf" \
          "drive-virtio0=$diskImage"
        rm "$diskImage"
        ${pkgs.zstd}/bin/zstd "vzdump-qemu-${cfg.filenameSuffix}.vma"
        mv "vzdump-qemu-${cfg.filenameSuffix}.vma.zst" "$out/"
```

I always suggest to quote variables because scripts break in unforseeable ways when something expand into a string with spaces.
