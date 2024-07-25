From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.extendMkDerivation: init
Date: Thu, 25 Jul 2024 14:44:25 +0000
Message-ID: <234651.rc1691580609@nixpkgs.nixlore.dev>
In-Reply-To: <234651.rc1691157994@nixpkgs.nixlore.dev>
References: <234651@nixpkgs.nixlore.dev> <234651.rc1691157994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234651#discussion_r1691580609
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

> It's possible to add it as a new feature, which would be great for `extendMkDerivation`.

Update:

Such a feature would also be surprising if the derived build helper doesn't have ellipses as an edge case.

Most `mkDerivation`-like build helpers have ellipsis to accept arbitrary arguments and pass them as derivation attributes. It would benefit them to inherit `__functionArgs` from the base build helper.

Trivial build helpers (defined in `pkgs/build-support/trivial-builders/default.nix`) usually avoid ellipses and take attributes from `derivationArgs` instead. Still, such situations would fall into the `adaptMkDerivation` use cases if support for fixed-point arguments is desired.

I like the idea of `__functionArgs` inheritance implemented in `extendMkDerivation`. Do I miss any other edge cases?
