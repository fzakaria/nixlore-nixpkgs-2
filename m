From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qemu-vm: simplify building nix store image
Date: Wed, 17 Apr 2024 20:01:52 +0000
Message-ID: <241373.rc1569448282@nixpkgs.nixlore.dev>
In-Reply-To: <241373.rc1567912055@nixpkgs.nixlore.dev>
References: <241373@nixpkgs.nixlore.dev> <241373.rc1567912055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241373#discussion_r1569448282
X-GitHub-Login: nikstur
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

Changed it to use `${hostPkgs.gnutar}/bin/tar` instead. Could you test it again?
