From: "klemensn" <klemensn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/generic-extlinux-compatible: don't copy to same fs
Date: Mon, 20 Jun 2022 09:26:11 +0000
Message-ID: <178191.rc901449621@nixpkgs.nixlore.dev>
In-Reply-To: <178191.patch.000b272ea30a@nixpkgs.nixlore.dev>
References: <178191@nixpkgs.nixlore.dev> <178191.patch.000b272ea30a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178191#discussion_r901449621
X-GitHub-Login: klemensn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/generic-extlinux-compatible/default.nix b/nixos/modules/system/boot/loader/generic-extlinux-compatible/default.nix
> @@ -65,6 +65,24 @@ in
> [...]
>  
> +      copyKernels = mkOption {
> +        default = false;
> +        type = types.bool;
> +        description = ''
> +          Whether to copy the necessary boot files into /boot, so
> +          /nix/store is not needed by the boot loader. This is done
> +          automatically if /boot is on a different partition than /.

You seem to have copied the description from `boot.loader.grub.copyKernels` but your code behaves differently.
