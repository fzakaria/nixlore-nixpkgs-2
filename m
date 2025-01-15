From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.extendMkDerivation: init
Date: Wed, 15 Jan 2025 16:01:12 +0000
Message-ID: <234651.rc1916924678@nixpkgs.nixlore.dev>
In-Reply-To: <234651.rc1916804872@nixpkgs.nixlore.dev>
References: <234651@nixpkgs.nixlore.dev> <234651.rc1916804872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234651#discussion_r1916924678
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/customisation.nix b/lib/customisation.nix
> @@ -730,4 +732,198 @@ rec {
> [...]
> +    : `transformDrv`: Function to apply to the result derivation (default to `lib.id`)
> +
> +    `mkDerivationBase`
> +    : Base build helper, the `mkDerivation`-like build helper to extend
> +
> +    `attrsOverlay`
> +    : An overlay of attribute set, like the one taken by [overrideAttrs](#sec-pkg-overrideAttrs).
> +    : It is the implementation detail of the result build helper.

> Since the function returned by calling this argument is added to the functionArgs, is this "implementation detail" not true?

Maybe it should be the "implementation" instead of the "implementation detail."

> If it is declared with the attribute set argument syntax (`{ ... }`) it **must** include a `...` to accept arbitrary names in the provided attrset, and it **must** provide a default for all its other arguments.

I think this requirement would hold only when `inheritFunctionArgs = true`. Functions with attribute-set-like set patterns without ellipsis still show their arguments via `lib.functionArgs`.

> I'd like to have a nicer name for this "inner function", but my attempts to name it are pretty unsuccessful. Maybe "inner overlay extension function"?

That is one of the two hard things in computer science :laughing: The idea of calling it an "attribute overlay" comes from `overrideAttrs`, which now accepts an extension (overlay) that would be applied to the attribute set passing to `mkDerivation`.
