From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.lists: add `replicate`
Date: Tue, 31 Jan 2023 20:02:12 +0000
Message-ID: <206611.rc1092420444@nixpkgs.nixlore.dev>
In-Reply-To: <206611.patch.7c4abbf80e14@nixpkgs.nixlore.dev>
References: <206611@nixpkgs.nixlore.dev> <206611.patch.7c4abbf80e14@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206611#discussion_r1092420444
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/lists.nix b/lib/lists.nix
> @@ -303,6 +303,18 @@ rec {
> [...]
> +
> +    Example:
> +      repeat "a" 3
> +      => [ "a" "a" "a" ]
> +      repeat true 2
> +      => [ true true ]
> +  */
> +  repeat = elem: n: genList (_: elem) n;

How about mirroring Haskell: https://hackage.haskell.org/package/base-4.17.0.0/docs/Prelude.html#v:replicate

```suggestion
  replicate = n: elem: genList (_: elem) n;
```
