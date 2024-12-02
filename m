From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.extendMkDerivation: init
Date: Mon, 02 Dec 2024 16:16:33 +0000
Message-ID: <234651.rc1866145832@nixpkgs.nixlore.dev>
In-Reply-To: <234651.patch.2439ead79150@nixpkgs.nixlore.dev>
References: <234651@nixpkgs.nixlore.dev> <234651.patch.2439ead79150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234651#discussion_r1866145832
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/customisation.nix b/lib/customisation.nix
> @@ -661,4 +662,196 @@ rec {
> [...]
> +    or `inheritFunctionArgs` to decide
> +    whether to inherit the `__functionArgs` from the base build helper.
> +
> +    # Inputs
> +
> +    `extendMkDerivation`-specific configurations
> +    : `inheritFunctionArgs`: Whether to inherit `__functionArgs` from the base build helper (default to `true`)
> +    : `modify`: Function to modify the result derivation (default to `lib.id`)

Bikeshedding: I'd name this `transform` or `derivationTransformFn`. `map` calls this function `apply`, and so does `lib.modules` and `lib.options`, and both of those are fine names with much history as well. Other places call this `mapFn` or `mergeFn`.

The only thing in `lib` that calls this function `modify` is a helper in `lib.debug.traceSeqN`.

Not blocking feedback, but I do like `derivationTransformFn` because it's quite descriptive and shows up in the output.
