From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lib/attrsets: add concatMapAttrs
Date: Thu, 17 Nov 2022 13:44:05 +0000
Message-ID: <201527.rc1025207834@nixpkgs.nixlore.dev>
In-Reply-To: <201527.patch.f993f8a18659@nixpkgs.nixlore.dev>
References: <201527@nixpkgs.nixlore.dev> <201527.patch.f993f8a18659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201527#discussion_r1025207834
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -355,6 +372,26 @@ rec {
> [...]
> +           (nameValuePair name value)
> +           (nameValuePair (name + value) value)
> +         ])
> +         { x = "a"; y = "b"; }
> +       => { x = "a"; xa = "a"; y = "b"; yb = "b"; }
> +  */
> +  mapAttrsMulti = f: flip pipe [ (mapAttrsToList f) concatLists listToAttrs ];
> +

This function is related to `concatMap`.

Let's first generalize `concatMap`. I'll use `List a` instead of `[a]`.

```haskell
concatMap :: (a -> List b) -> List a -> List b

-- generalize List -->

bind :: (a -> f b) -> f a -> f b

-- specialize f to Attrset -->

concatMapAttrs :: (a -> Attrset b) -> Attrset a -> Attrset b
```

This is a slightly different, but perhaps nicer interface.

```nix
# Example:
       concatMapAttrs
         (name: value: {
           ${name} = value; 
           "${name + value}" = value;
         })
         { x = "a"; y = "b"; }
       => { x = "a"; xa = "a"; y = "b"; yb = "b"; }
```

It'd be something like this, I think.

```
flip pipe [ (mapAttrs f) attrValues (foldl' merge {}) ]
```

I would think that the last function was already available somewhere.


I also think `joinAttrs :: (String -> String -> String) -> Attrset (Attrset a) -> Attrset a` would be a good function to have.
It could be generalized to `joinAttrsRecursiveUntil` as well, with `(List String -> String)`.

Well, the `join` ones are just a thought, but `concatMapAttrs` will make this PR a bit cleaner.
