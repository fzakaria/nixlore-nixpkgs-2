From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/proxmox-image: init
Date: Fri, 05 Nov 2021 19:56:17 +0000
Message-ID: <144013.rc743940579@nixpkgs.nixlore.dev>
In-Reply-To: <144013.patch.9c3ce249708e@nixpkgs.nixlore.dev>
References: <144013@nixpkgs.nixlore.dev> <144013.patch.9c3ce249708e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144013#discussion_r743940579
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/proxmox-image.nix b/nixos/modules/virtualisation/proxmox-image.nix
> @@ -0,0 +1,166 @@
> [...]
> +              sha256 = "1z467xnmfmry3pjy7p34psd5xdil9x0apnbvfz8qbj0bf9fgc8zf";
> +            };
> +          in super.patches ++ [ vma-patch ];
> +          buildInputs = super.buildInputs ++ [ pkgs.libuuid ];
> +        });
> +      in
> +      ''
> +        ${vma}/bin/vma create "vzdump-qemu-${cfg.filenameSuffix}.vma" -c ${cfgFile "qemu-server.conf" (cfg.qemuConf // cfg.qemuExtraConf)}/qemu-server.conf drive-virtio0=$diskImage

```suggestion
        ${vma}/bin/vma create "vzdump-qemu-${cfg.filenameSuffix}.vma" \
          -c ${cfgFile "qemu-server.conf" (cfg.qemuConf // cfg.qemuExtraConf)}/qemu-server.conf drive-virtio0=$diskImage
```
