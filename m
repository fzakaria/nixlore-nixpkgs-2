From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nixos-install: build system using local nix store first
Date: Wed, 30 Jun 2021 00:23:20 +0000
Message-ID: <128698.rc661046832@nixpkgs.nixlore.dev>
In-Reply-To: <128698.patch.ac6b3596f427@nixpkgs.nixlore.dev>
References: <128698@nixpkgs.nixlore.dev> <128698.patch.ac6b3596f427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128698#discussion_r661046832
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/nixos-install.sh b/nixos/modules/installer/tools/nixos-install.sh
> @@ -147,6 +147,14 @@ if [[ -z $system ]]; then
> [...]
>          echo "building the configuration in $NIXOS_CONFIG..."
> +
> +        # We build the flake twice to populate the local nix store with
> +        # all of the paths needed to do installation.
> +        # This is to avoid situations where `nix-build --store <path> --extra-substitutres auto?trusted=1`
> +        # errors on paths not being found in the local nix store.
> +        # See https://github.com/NixOS/nixpkgs/issues/126141 for more details.
> +        nix-build "${extraBuildFlags[@]}" \

Probably also want a `--no-out-link` somewhere in there.
