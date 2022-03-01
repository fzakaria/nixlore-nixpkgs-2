From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Introduce `types.optionType` and use it for `freeformType`
Date: Tue, 01 Mar 2022 10:35:51 +0000
Message-ID: <149689.rc816647174@nixpkgs.nixlore.dev>
In-Reply-To: <149689.patch.5cbeddfde486@nixpkgs.nixlore.dev>
References: <149689@nixpkgs.nixlore.dev> <149689.patch.5cbeddfde486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149689#discussion_r816647174
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -525,6 +529,31 @@ rec {
> [...]
> +              options = lib.mkOption {
> +                type = value;
> +              };
> +            }
> +          ) defs;
> +          # Merges all the types into a single one, including submodule merging.
> +          # This also propagates file information to all submodules
> +          mergedOption = fixupOptionType loc (mergeOptionDecls loc optionModules);

Do we need `fixupOptionType`?
I don't think this type will be used on (legacy) option sets.
