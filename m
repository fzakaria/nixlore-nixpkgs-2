From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] `lib`: Working with nested attrsets of packages
Date: Fri, 09 Jun 2023 22:39:05 +0000
Message-ID: <202517.rc1224858302@nixpkgs.nixlore.dev>
In-Reply-To: <202517.rc1224776933@nixpkgs.nixlore.dev>
References: <202517@nixpkgs.nixlore.dev> <202517.rc1224776933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202517#discussion_r1224858302
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -125,6 +125,44 @@ rec {
>    */
>    concatMapAttrs = f: flip pipe [ (mapAttrs f) attrValues (foldl' mergeAttrs { }) ];
> 
> +  /*
> +    `joinAttrsRecursive <joinPath> <upTo>` flattens nested attribute sets by

Actually you can `join` `attrsOf`, based on Haskell's idea of what that word should mean.

```haskell
join :: Monad m => m (m a) -> m a
```

where `m` can be something like `attrsOf` (ignoring the fact that its `Monad` instance would be unlawful)

```haskell
join :: AttrsOf (AttrsOf a) -> AttrsOf a
```

Now make it recursive (not easily represented in Haskell syntax, fwiw), and additionally use the other meaning of `join` for the string combobulation and you have `joinAttrsRecursive`.

I think there's something poetic about using both meanings of "join", but maybe that's just me.

Anyway, `join` and `flatten` are close to synonymous between languages, and using a different word for the unlawful variation that we're dealing with here seems appropriate to me.

`flatten` may be easier to find though, so idk.
