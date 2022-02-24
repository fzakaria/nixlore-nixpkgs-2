From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] lib.modules: Let module declare options directly in bare submodule
Date: Thu, 24 Feb 2022 14:52:16 +0000
Message-ID: <156533.rc813956660@nixpkgs.nixlore.dev>
In-Reply-To: <156533.rc791704037@nixpkgs.nixlore.dev>
References: <156533@nixpkgs.nixlore.dev> <156533.rc791704037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156533#discussion_r813956660
X-GitHub-Login: ncfavier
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

I think what I meant was that the first two cases can be combined into one as they return the same value (`map optionTreeToOption decls == decls` in the first case).

```nix
if optionDecls == [] then
  mergeModules' loc decls defns
else if (lib.head optionDecls).options.type.name != "submodule" then
  throw "The option ... is a prefix of ..."
else
  let opt = fixupOptionType loc (mergeOptionDecls loc (map optionTreeToOption decls));
  in {
    matchedOptions = evalOptionValue loc opt defns';
    unmatchedDefns = [];
  }
```

~I don't think this hurts performance?~ I guess it calls `optionTreeToOption` more. A solution might be to make `map optionTreeToOption` a fold that returns a boolean indicating whether it saw any non-options, that way we can maybe avoid the `filter isOption` call. (Does this kind of micro-optimisation really matter in practice?)

 It might slightly change the semantics if `decls == []`, but is that case even possible?
