From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qemu-vm: add `virtualisation.memorySize < 2048` assertion on 32bit
Date: Sat, 27 May 2023 15:10:14 +0000
Message-ID: <234266.rc1208031504@nixpkgs.nixlore.dev>
In-Reply-To: <234266.patch.5dbd4f32433b@nixpkgs.nixlore.dev>
References: <234266@nixpkgs.nixlore.dev> <234266.patch.5dbd4f32433b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234266#discussion_r1208031504
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
> @@ -863,7 +863,13 @@ in
>                    The address must be in the default VLAN (10.0.2.0/24).
>                '';
>            }
> -        ]));
> +        ])) ++ [
> +          { assertion = pkgs.stdenv.hostPlatform.is32bit && cfg.memorySize < 2047;

I think this should be `pkgs.stdenv.hostPlatform.is32bit -> cfg.memorySize < 2047`
