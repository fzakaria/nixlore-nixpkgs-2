From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib/modules: Short-circuit unmatchedDefns when configs is empty
Date: Wed, 03 Nov 2021 17:49:29 +0000
Message-ID: <144022.rc742193958@nixpkgs.nixlore.dev>
In-Reply-To: <144022.patch.844a9e746f92@nixpkgs.nixlore.dev>
References: <144022@nixpkgs.nixlore.dev> <144022.patch.844a9e746f92@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144022#discussion_r742193958
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -430,10 +430,16 @@ rec {
> [...]
> +          # When no config values exist, there can be no unmatched config, so
> +          # we short circuit and avoid evaluating more _options_ than necessary.
> +          {}
> +        else
> +          # Propagate all unmatched definitions from nested option sets
> +          mapAttrs (n: v: v.unmatchedDefns) resultsByName
> +          # Plus the definitions for the current prefix that don't have a matching option
> +          // removeAttrs defnsByName' (attrNames matchedOptions);

After taking a closer look, I think the main savings come from `defnsByName'` not being evaluated when `configs == []`, meaning that `config` sections aren't evaluated when not needed.

Since this does make module more lazy to some degree it would be awesome if we could have a test case that shows that ensures that extra lazy behavior so we can see the impact and prevent future regressions of it.
