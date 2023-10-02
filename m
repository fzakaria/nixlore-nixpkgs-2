From: "IreneKnapp" <IreneKnapp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/flake: set up NIX_PATH and system flake registry automatically
Date: Mon, 02 Oct 2023 22:31:27 +0000
Message-ID: <254405.rc1343225078@nixpkgs.nixlore.dev>
In-Reply-To: <254405.r1653608297@nixpkgs.nixlore.dev>
References: <254405@nixpkgs.nixlore.dev> <254405.r1653608297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254405#discussion_r1343225078
X-GitHub-Login: IreneKnapp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/nixpkgs.nix b/nixos/modules/misc/nixpkgs.nix
> @@ -324,74 +324,135 @@ in
> [...]
> +        type = types.bool;
> +
> +        default = cfg.flake.source != null;
> +        defaultText = "config.nixpkgs.flake.source != null";
> +
> +        description = mdDoc ''
> +          Whether to create `/etc/nix/inputs/nixpkgs` as a symlink to the version of nixpkgs that
> +          the NixOS system was built with and set `NIX_PATH` to include `/etc/nix/inputs/nixpkgs`.

just to be absolutely clear: the symlink points to a path in the store, right?
