From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] lib.modules: Let module declare options directly in bare submodule
Date: Thu, 24 Feb 2022 16:45:40 +0000
Message-ID: <156533.rc814071153@nixpkgs.nixlore.dev>
In-Reply-To: <156533.rc791704037@nixpkgs.nixlore.dev>
References: <156533@nixpkgs.nixlore.dev> <156533.rc791704037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156533#discussion_r814071153
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -490,7 +502,15 @@ rec {
> [...]
> -              throw "The option `${showOption loc}' in `${firstOption._file}' is a prefix of options in `${firstNonOption._file}'."
> +              if firstOption.options.type?isSubmodule && firstOption.options.type.isSubmodule
> +              then
> +                let opt = fixupOptionType loc (mergeOptionDecls loc (map optionTreeToOption decls));
> +                in {
> +                  matchedOptions = evalOptionValue loc opt defns';
> +                  unmatchedDefns = [];
> +                }

> I guess it calls optionTreeToOption more.

Exactly. Calls are quite expensive.

> make `map optionTreeToOption` a fold

I don't expect going from two list function to a single currying list function to be an improvement. Having to then store both results as an intermediate value is very likely to make it more expensive.

> Does this kind of micro-optimisation really matter in practice?

Often it doesn't, but this code is called very frequently. OfBorg's total allocated bytes are down by 1/800th. I'd say that's not insignificant. I'd speculate based on the numbers that a `builtins.count` could achieve four times that, or 0.5%.

I don't think we need to improve performance any further in this PR, but It will be interesting to try something in a follow up, so we can see the effect of a single change.
