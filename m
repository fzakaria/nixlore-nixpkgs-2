From: "peterwaller-arm" <peterwaller-arm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qemu-vm: simplify building nix store image
Date: Wed, 17 Apr 2024 21:26:12 +0000
Message-ID: <241373.rc1569573471@nixpkgs.nixlore.dev>
In-Reply-To: <241373.rc1567912055@nixpkgs.nixlore.dev>
References: <241373@nixpkgs.nixlore.dev> <241373.rc1567912055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241373#discussion_r1569573471
X-GitHub-Login: peterwaller-arm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
> @@ -135,32 +135,25 @@ let
> [...]
> -            )
> -          ''
> -        )
> +      ${lib.optionalString (cfg.useNixStoreImage) ''
> +        echo "Creating Nix store image..."
> +
> +        tar --create \
> +          --absolute-names \

LGTM.
