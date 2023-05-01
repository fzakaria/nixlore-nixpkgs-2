From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/netboot: use initialRamdisk and prepend the nix store squashfs
Date: Mon, 01 May 2023 09:59:29 +0000
Message-ID: <228810.rc1181493220@nixpkgs.nixlore.dev>
In-Reply-To: <228810.patch.0450560eb273@nixpkgs.nixlore.dev>
References: <228810@nixpkgs.nixlore.dev> <228810.patch.0450560eb273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228810#discussion_r1181493220
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/netboot/netboot.nix b/nixos/modules/installer/netboot/netboot.nix
> @@ -72,32 +76,33 @@ with lib;
> [...]
> -          }
> -        ];
> -    };
> +    # Append the store to the initrd
> +    boot.initrd.prepend =
> +    let
> +      nixStoreCpio = pkgs.makeInitrdNG {
> +        inherit (config.boot.initrd) compressor;

Why do we compress the squashfs?
