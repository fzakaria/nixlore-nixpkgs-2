From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Introduce `types.optionType` and use it for `freeformType`
Date: Tue, 01 Mar 2022 18:30:16 +0000
Message-ID: <149689.rc817036189@nixpkgs.nixlore.dev>
In-Reply-To: <149689.rc816647174@nixpkgs.nixlore.dev>
References: <149689@nixpkgs.nixlore.dev> <149689.rc816647174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149689#discussion_r817036189
X-GitHub-Login: infinisil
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

`fixupOptionType` actually seems to do a bit more than just what it says on the tin. Specifically it also does the `getSubModules`/`substSubModules` business, which makes sure that all submodules provided by all option declarations get merged together into the same type.

So I think it's better to just reuse `fixupOptionType` for now. In the future when the legacy stuff is removed we should probably rename this function for more clarity (or integrate it into `mergeOptionDecls`). I think that's outside of the scope of this PR though.
