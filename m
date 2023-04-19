From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/qemu-vm: refactor bootDisk using make-disk-image
Date: Wed, 19 Apr 2023 22:46:29 +0000
Message-ID: <207039.rc1171920515@nixpkgs.nixlore.dev>
In-Reply-To: <207039.rc1171917581@nixpkgs.nixlore.dev>
References: <207039@nixpkgs.nixlore.dev> <207039.rc1171917581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207039#discussion_r1171920515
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

All in all, the most consistent naming for me would be
- `rootDrive` for the main drive of the system, e.g. /dev/vda (when booting on UEFI this contains the ESP and the rootfs, when booting in legacy mode this only really contains the rootfs)
- `bootPartition`, pointing to the ESP (e.g. /dev/vda1) or `null`
- `rootDevice`, which can either be a partition (e.g. /dev/vda1) or a drive (e.g. /dev/vda).

The name "device" then is the ambiguous term signifying something can either be a "drive" or a "partition".

Ideally all the options then also use these names consistently in the descriptions.
