From: "IreneKnapp" <IreneKnapp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/flake: set up NIX_PATH and system flake registry automatically
Date: Fri, 27 Oct 2023 23:23:08 +0000
Message-ID: <254405.rc1375115995@nixpkgs.nixlore.dev>
In-Reply-To: <254405.rc1367706344@nixpkgs.nixlore.dev>
References: <254405@nixpkgs.nixlore.dev> <254405.rc1367706344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254405#discussion_r1375115995
X-GitHub-Login: IreneKnapp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/nixpkgs.nix b/nixos/modules/misc/nixpkgs.nix
> @@ -324,74 +324,152 @@ in
> [...]
> +      setNixPath = mkOption {
> +        type = types.bool;
> +
> +        default = cfg.flake.source != null;
> +        defaultText = "config.nixpkgs.flake.source != null";
> +
> +        description = mdDoc ''
> +          Whether to create `/etc/nix/inputs/nixpkgs` as a symlink to the store path of the nixpkgs

hmmm yeah, on non-nixos cases it does make sense to talk about the inputs of a profile, but not all profiles will necessarily have a specific, single nixpkgs input in the way that nixos configurations are built out of a specific nixpkgs (even if they also include packages from other ones).

like in particular, I don't use mutable state installation so I don't really know the details but I imagine it must be pretty common to end up with a mixed batch of packages from different versions, for people who do?
