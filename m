From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/qemu-vm: refactor bootDisk using make-disk-image
Date: Wed, 19 Apr 2023 23:55:19 +0000
Message-ID: <207039.rc1171953209@nixpkgs.nixlore.dev>
In-Reply-To: <207039.rc1171929139@nixpkgs.nixlore.dev>
References: <207039@nixpkgs.nixlore.dev> <207039.rc1171929139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207039#discussion_r1171953209
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
> @@ -362,25 +324,48 @@ in
> [...]
>        };
>  
> -    virtualisation.persistBootDevice =
> +    virtualisation.rootDevice =
>        mkOption {
> -        type = types.bool;
> -        default = false;
> +        type = types.path;

Ah ok understood.
