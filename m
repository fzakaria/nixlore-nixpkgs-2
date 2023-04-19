From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/qemu-vm: refactor bootDisk using make-disk-image
Date: Wed, 19 Apr 2023 23:46:43 +0000
Message-ID: <207039.rc1171949543@nixpkgs.nixlore.dev>
In-Reply-To: <207039.rc1171917581@nixpkgs.nixlore.dev>
References: <207039@nixpkgs.nixlore.dev> <207039.rc1171917581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207039#discussion_r1171949543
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

> Naming it rootDrive seems to make it relevant when you don't have a bootloader.

But you use the `bootLoaderDevice` even when you don't have a bootloader here https://github.com/NixOS/nixpkgs/blob/07f5a705e2dd61e3f681640414c0e6f4c761aba1/nixos/modules/virtualisation/qemu-vm.nix#L261

Doesn't that make it relevant even when I don't have a bootloader? Or am I missing something?
