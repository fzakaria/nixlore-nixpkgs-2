From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] `lib.lists.foldl'`: Make stricter, tests and docs
Date: Thu, 21 Sep 2023 19:44:51 +0000
Message-ID: <256544.rc1333528517@nixpkgs.nixlore.dev>
In-Reply-To: <256544.patch.3b6169f87be4@nixpkgs.nixlore.dev>
References: <256544@nixpkgs.nixlore.dev> <256544.patch.3b6169f87be4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256544#discussion_r1333528517
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/lists.nix b/lib/lists.nix
> @@ -94,7 +94,14 @@ rec {
>  
>       Type: foldl' :: (b -> a -> b) -> b -> [a] -> b
>    */
> -  foldl' = builtins.foldl' or foldl;
> +  foldl' =
> +    f: acc: list:
> +    # The builtin `foldl'` is a bit lazier than expected, see https://github.com/NixOS/nix/pull/7158.

```suggestion
    # The builtin `foldl'` is a bit lazier than one might expect. See https://github.com/NixOS/nix/pull/7158.
```
