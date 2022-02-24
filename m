From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] lib.modules: Let module declare options directly in bare submodule
Date: Thu, 24 Feb 2022 14:14:01 +0000
Message-ID: <156533.rc813918963@nixpkgs.nixlore.dev>
In-Reply-To: <156533.rc791704037@nixpkgs.nixlore.dev>
References: <156533@nixpkgs.nixlore.dev> <156533.rc791704037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156533#discussion_r813918963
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

Done.
It could be made even less repetitive, but that would require more conditionals or function calls that I'd prefer not to add because of evaluation performance.
