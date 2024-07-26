From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.extendMkDerivation: init
Date: Fri, 26 Jul 2024 00:59:19 +0000
Message-ID: <234651.rc1692349591@nixpkgs.nixlore.dev>
In-Reply-To: <234651.rc1691157994@nixpkgs.nixlore.dev>
References: <234651@nixpkgs.nixlore.dev> <234651.rc1691157994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234651#discussion_r1692349591
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/customisation.nix b/lib/customisation.nix
> @@ -661,4 +662,171 @@ rec {
> [...]
> +    # Argument set adapter, a function in the form `finalAttrs: args: { ... }`
> +    # which turns the argument set of the result build helper into that for the
> +    # base build helper.
> +    # This acts as the implementation detail of the result build helper.
> +    adaptArgs:
> +    mirrorFunctionArgs
> +      # Make the __functionArgs looks like one from a build helper accepting plain attribute set.
> +      (adaptArgs { })

Ah, I just forgot the ellipsis. Non-'mkDerivation'- like build helpers— trivial build helpers, fetchers, etc.—usually use `derivationArgs` instead of ellipsis. They need `adaptMkDerivation` to remove `derivationArgs` while taking fixed-point arguments. Whether or not we should add fixed-point arguments support to trivial build helpers is debatable, but it's good to leave some room for such support.

An extra configuration attribute set might be a good idea. If only we have `builtins.functionInfo` (NixOS/nix#8961 or NixOS/nix#8908) or something like that!
