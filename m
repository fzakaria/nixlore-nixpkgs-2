From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/qemu-vm: refactor bootDisk using make-disk-image
Date: Wed, 19 Apr 2023 22:40:41 +0000
Message-ID: <207039.rc1171917581@nixpkgs.nixlore.dev>
In-Reply-To: <207039.patch.614b83a3285c@nixpkgs.nixlore.dev>
References: <207039@nixpkgs.nixlore.dev> <207039.patch.614b83a3285c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207039#discussion_r1171917581
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
> @@ -362,25 +324,48 @@ in
>            '';
>        };
>  
> -    virtualisation.bootDevice =
> +    virtualisation.bootLoaderDevice =

I think this option should be called `rootDrive` be since you're looking up the "root"  in `cfg.qemu.drives` for the default value.

`bootLoaderDevice` to me sounds like something special that only contains the ESP or some other legacy booting fun. I would not think of the main drive of a system.

The available names (drive, disk, device, partition) are very easy to confuse so we should ensure that if nothing else we at least use them consistently.
