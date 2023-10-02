From: "IreneKnapp" <IreneKnapp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/flake: set up NIX_PATH and system flake registry automatically
Date: Mon, 02 Oct 2023 08:30:35 +0000
Message-ID: <254405.rc1342411366@nixpkgs.nixlore.dev>
In-Reply-To: <254405.r1652313758@nixpkgs.nixlore.dev>
References: <254405@nixpkgs.nixlore.dev> <254405.r1652313758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254405#discussion_r1342411366
X-GitHub-Login: IreneKnapp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/nixpkgs.nix b/nixos/modules/misc/nixpkgs.nix
> @@ -324,74 +324,131 @@ in
> [...]
> +
> +      setNixPath = mkOption {
> +        type = types.bool;
> +
> +        default = false;
> +
> +        description = mdDoc ''
> +          Whether to create /etc/nix/inputs/nixpkgs as a symlink and set

This could use more documentation about where the symlink points to. I mean, I assume it points to the path to the derivation that nixos is being built out of, but there must be an appropriately precise way to say that...
