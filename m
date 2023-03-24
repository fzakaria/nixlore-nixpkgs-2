From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] init: lib.{collect',flattenAttrs}
Date: Fri, 24 Mar 2023 11:53:06 +0000
Message-ID: <221608.rc1147483117@nixpkgs.nixlore.dev>
In-Reply-To: <221608.patch.d65b3968a0a1@nixpkgs.nixlore.dev>
References: <221608@nixpkgs.nixlore.dev> <221608.patch.d65b3968a0a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221608#discussion_r1147483117
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -444,6 +444,105 @@ rec {
> [...]
> +  /* Flatten an attribute set `attrs` with nested attributes where leaf nodes
> +     verify a given predicate named `pred`. That is, a flattened set will have
> +     all leaf values at top level. Attribute paths are transformed to names
> +     using the function `f`.
> +
> +     Attention:
> +       Using this function on attribute sets that refer to themselves will cause
> +       infinite recursion if the predicate allows that.

```suggestion
       If your input is cyclic or diverging, make sure that `isLeaf` only returns `true` for a finite part of your input.
       The returned flat attribute set does not exhibit the laziness of the original input.
       Specifically, `flattenAttrs` can not return before evaluating all leaves (except when `f` behaves as `x: true`, in which case `flattenAttrs f` is a convoluted attribute renaming function).
```

Diverging inputs also need a good `isLeaf`.
Might want to simplify my phrasing though; not sure.
