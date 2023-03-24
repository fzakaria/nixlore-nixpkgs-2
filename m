From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] init: lib.{collect',flattenAttrs}
Date: Fri, 24 Mar 2023 11:47:59 +0000
Message-ID: <221608.rc1147477467@nixpkgs.nixlore.dev>
In-Reply-To: <221608.patch.d65b3968a0a1@nixpkgs.nixlore.dev>
References: <221608@nixpkgs.nixlore.dev> <221608.patch.d65b3968a0a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221608#discussion_r1147477467
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -444,6 +444,105 @@ rec {
> [...]
> +          [ ];
> +    in
> +    visit [ ] attrs;
> +
> +  /* Flatten an attribute set `attrs` with nested attributes where leaf nodes
> +     verify a given predicate named `pred`. That is, a flattened set will have
> +     all leaf values at top level. Attribute paths are transformed to names
> +     using the function `f`.

```suggestion
  /* Consider the final argument to be the root of a tree.
     Every node that satisfies `isLeaf` or is not an attribute set is considered a leaf.
     Derive an attribute name from each path using `f`, and return them as a single attribute set.
```

More declarative, less control flow.
