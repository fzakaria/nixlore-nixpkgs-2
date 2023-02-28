From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add: lib.foldlAttrs
Date: Tue, 28 Feb 2023 12:36:05 +0000
Message-ID: <218776.rc1119999387@nixpkgs.nixlore.dev>
In-Reply-To: <218776.patch.15a8d05ba592@nixpkgs.nixlore.dev>
References: <218776@nixpkgs.nixlore.dev> <218776.patch.15a8d05ba592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218776#discussion_r1119999387
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -333,6 +333,39 @@ rec {
> [...]
>  
> +   /*
> +    Like builtins.foldl' but for Attrsets.
> +    Iterates over every nameValuePair in the given AttrSet.
> +    The result can be appended to `acc` which gets finally returned.
> +    Example
> +      reduceAttrs
> +      (acc: {name, value}:

```suggestion
      (acc: name: value:
```

All of the attrset-specific present the pair as a curried function call, so let's make it consistent.
Another benefit is that callers can choose their own names more easily.
