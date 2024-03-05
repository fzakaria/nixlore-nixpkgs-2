From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: Add encapsulate, attrsets that have overlay-based private attrs in their closure
Date: Tue, 05 Mar 2024 18:12:05 +0000
Message-ID: <158781.rc1513283895@nixpkgs.nixlore.dev>
In-Reply-To: <158781.patch.0067cf4fc2ff@nixpkgs.nixlore.dev>
References: <158781@nixpkgs.nixlore.dev> <158781.patch.0067cf4fc2ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158781#discussion_r1513283895
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fixed-points.nix b/lib/fixed-points.nix
> @@ -110,4 +110,94 @@ rec {
> [...]
> +        a new, immutable state value, which means copying the whole state up to
> +        that point.
> +
> +  */
> +  encapsulate = layerZero:
> +    let
> +      fixed = layerZero ({ extend = f: encapsulate (extends f layerZero); } // fixed);
> +    in fixed.public;

```suggestion
    in fixed.result;
```

Instead of `public`, we could use `result`, to avoid being too much like object-oriented programming, as that seems to be [a concern](https://github.com/NixOS/nixpkgs/pull/158781#issuecomment-1033800027).

Personally I actually prefer `public`, because I find the association with object-oriented programming useful, even if it doesn't implement messages.

Similarly, imperative languages that implement functional features don't reinvent all names. For instance, when a language implements a functional list processing API, they use the simple function names that were supposed to be used with pure functions, even though that can't be enforced. `map` is just a better name than `traverse`, let alone `traverseIO`.
This kind of thing is accepted.

If we do insist on something like `result`, we should also rename `encapsulate`, and make it all about "an attrset fixpoint where one of the attrs is the result", or "an overridable scope where one of the variables is returned". I have no idea how to turn that into a name.
