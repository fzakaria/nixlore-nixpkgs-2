From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] lib.modules: Let module declare options directly in bare submodule
Date: Tue, 25 Jan 2022 13:22:22 +0000
Message-ID: <156533.rc791704037@nixpkgs.nixlore.dev>
In-Reply-To: <156533.patch.c4b38702e59e@nixpkgs.nixlore.dev>
References: <156533@nixpkgs.nixlore.dev> <156533.patch.c4b38702e59e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156533#discussion_r791704037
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

This could probably be deduplicated with the code just above.
