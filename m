From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] `lib.lists.foldl'`: Make stricter, tests and docs
Date: Thu, 21 Sep 2023 19:46:27 +0000
Message-ID: <256544.rc1333529834@nixpkgs.nixlore.dev>
In-Reply-To: <256544.patch.3b6169f87be4@nixpkgs.nixlore.dev>
References: <256544@nixpkgs.nixlore.dev> <256544.patch.3b6169f87be4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256544#discussion_r1333529834
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/lists.nix b/lib/lists.nix
> @@ -94,7 +94,14 @@ rec {
> [...]
>    */
> -  foldl' = builtins.foldl' or foldl;
> +  foldl' =
> +    f: acc: list:
> +    # The builtin `foldl'` is a bit lazier than expected, see https://github.com/NixOS/nix/pull/7158.
> +    # In particular, the initial accumulator value is not forced before the iteration starts.
> +    # To maintain backwards compatibility, this can't be changed in the Nix language.
> +    # We can however ensure that the version Nixpkgs has the more intuitive behavior.

```suggestion
```

This is for the commit message and perhaps the Nix manual.
