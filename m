From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nixpkgs: make `nixpkgs.config` mergeable
Date: Wed, 19 Oct 2022 21:35:11 +0000
Message-ID: <194207.rc999955063@nixpkgs.nixlore.dev>
In-Reply-To: <194207.rc999644923@nixpkgs.nixlore.dev>
References: <194207@nixpkgs.nixlore.dev> <194207.rc999644923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194207#discussion_r999955063
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -884,6 +885,28 @@ rec {
> [...]
> +      check = builtins.isFunction;
> +      merge = const
> +        (foldl'
> +          (final: override: pkgs:
> +            let
> +              final' = final pkgs;
> +            in final' // (override.value (pkgs // final')))
> +          (const {}));

Almost. I think not because of the `optCall`, which allows either functions or attribute sets directly
