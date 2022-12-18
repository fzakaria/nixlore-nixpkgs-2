From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lib: add apply and callWith
Date: Sun, 18 Dec 2022 18:40:17 +0000
Message-ID: <206619.rc1051646987@nixpkgs.nixlore.dev>
In-Reply-To: <206619.rc1051501050@nixpkgs.nixlore.dev>
References: <206619@nixpkgs.nixlore.dev> <206619.rc1051501050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206619#discussion_r1051646987
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/customisation.nix b/lib/customisation.nix
> @@ -296,4 +296,32 @@ rec {
> [...]
> +
> +  /* Apply a function to an attrset or potential args, automatically filtering
> +     the set to those the function can accept.
> +     NOTE: This is strictly meant to be used with functions that accept attrsets
> +     as their argument, and is best suited for use with `setFunctionArgs'.
> +
> +     nix-repl> lib.apply ( { x, y }: x + y ) { x = 1; y = 2; z = -1; }
> +     3

It's not just a lambda, but equivalent to

```
nix-repl> let r = lib.applyArgs ({ a, b }: { a = b; b = 1; }) r; in r
error: infinite recursion encountered
```
