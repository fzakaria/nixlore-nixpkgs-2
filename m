From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/qemu-vm: refactor bootDisk using make-disk-image
Date: Sun, 16 Apr 2023 14:13:11 +0000
Message-ID: <207039.rc1167934150@nixpkgs.nixlore.dev>
In-Reply-To: <207039.patch.614b83a3285c@nixpkgs.nixlore.dev>
References: <207039@nixpkgs.nixlore.dev> <207039.patch.614b83a3285c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207039#discussion_r1167934150
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
> @@ -365,22 +326,45 @@ in
> [...]
>          example = "/dev/vda";
>          description =
>            lib.mdDoc ''
> -            The disk to be used for the root filesystem.
> +            The disk to be used for the boot filesystem.
> +            By default, it is the same disk as the root filesystem.
> +          '';
> +        };

Given this changes the meaning of the option (which it was sorta poorly named to begin with), I feel like we should at a minimum include release notes describing the change and addition of `virtualisation.rootDevice`

I also wonder if we should still rename the option anyway so we can add `mkRemovedOption` and give a useful error for any downstream users of it (I don't imagine there are many downstream users though, if any at all, so I do not feel strongly on it)
