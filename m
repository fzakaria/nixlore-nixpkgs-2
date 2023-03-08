From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add: lib.foldlAttrs
Date: Wed, 08 Mar 2023 14:43:53 +0000
Message-ID: <218776.rc1129549713@nixpkgs.nixlore.dev>
In-Reply-To: <218776.patch.15a8d05ba592@nixpkgs.nixlore.dev>
References: <218776@nixpkgs.nixlore.dev> <218776.patch.15a8d05ba592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218776#discussion_r1129549713
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -333,6 +333,66 @@ rec {
>        ) (attrNames set)
>      );
>  
> +   /*
> +    Like builtins.foldl' but for Attrsets.
> +    Iterates over every nameValuePair in the given AttrSet.
> +    The result can be appended to `acc` which gets finally returned.

```suggestion
    Like builtins.foldl' but for attribute sets.
    Iterates over every name-value pair in the given attribute set.
    The result of the callback function is often called `acc` for accumulator. It is passed between callbacks from left to right and the final `acc` is the return value of `foldlAttrs`.
```
