From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [exploratory] Module system `types.record`, `types.fix`
Date: Thu, 30 May 2024 17:09:50 +0000
Message-ID: <257511.rc1621120811@nixpkgs.nixlore.dev>
In-Reply-To: <257511.patch.c76510919e37@nixpkgs.nixlore.dev>
References: <257511@nixpkgs.nixlore.dev> <257511.patch.c76510919e37@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257511#discussion_r1621120811
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types/record.nix b/lib/types/record.nix
> @@ -0,0 +1,86 @@
> [...]
> +
> +let
> +  inherit (lib)
> +    mapAttrs zipAttrsWith removeAttrs attrNames showOption
> +    mergeDefinitions mkOptionType isAttrs
> +    ;
> +
> +  record = args@{ fields, wildcard ? null }:

What's missing is something like `optionalFields`.
It's best not to mix required fields and optional fields, because
- required fields can be returned without looking at their declarations, making it a bit more lazy, which is good for performance and robustness
- if we don't have optional or wildcard fields, we can return all the fields without even looking at the definitions
- it avoids having to partition the required and optional fields at runtime, which we'd then have to do; it's more efficient this way
