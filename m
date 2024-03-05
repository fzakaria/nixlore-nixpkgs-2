From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: Add encapsulate, attrsets that have overlay-based private attrs in their closure
Date: Tue, 05 Mar 2024 18:22:10 +0000
Message-ID: <158781.rc1513304140@nixpkgs.nixlore.dev>
In-Reply-To: <158781.patch.0067cf4fc2ff@nixpkgs.nixlore.dev>
References: <158781@nixpkgs.nixlore.dev> <158781.patch.0067cf4fc2ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158781#discussion_r1513304140
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fixed-points.nix b/lib/fixed-points.nix
> @@ -110,4 +110,94 @@ rec {
> [...]
> +        chain only, one problem remains. Every method invocation has to produce
> +        a new, immutable state value, which means copying the whole state up to
> +        that point.
> +
> +  */
> +  encapsulate = layerZero:
> +    let
> +      fixed = layerZero ({ extend = f: encapsulate (extends f layerZero); } // fixed);

Idea:

```suggestion
      fixed = layerZero (fixed // { extend = f: encapsulate ((fixed.extends or extends) f layerZero); });
```

This allows the base layer (or subsequent layers) to pick a "merge function" that implements extension differently - ie not overlay-style extension, but something more suitable for the use case.
Possible improvements that can be opted into this way: attribute deletion, nested merging, or a layered cousin of the module system.
Maybe the predictability of `lib.extends` is an important feature though.
