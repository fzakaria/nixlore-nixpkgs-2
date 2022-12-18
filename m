From: "alex-ameen" <alex-ameen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lib: add apply and callWith
Date: Sun, 18 Dec 2022 20:48:30 +0000
Message-ID: <206619.rc1051662669@nixpkgs.nixlore.dev>
In-Reply-To: <206619.rc1051501050@nixpkgs.nixlore.dev>
References: <206619@nixpkgs.nixlore.dev> <206619.rc1051501050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206619#discussion_r1051662669
X-GitHub-Login: alex-ameen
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

Wait I just reread this again.

The `applyArgs` here is right to blow up because your second argument isn't an attrset.

This could be fixed with an `assert builtins.isAttrs args;` so that the error message is more sensible, but at bottom this is a type mismatch.

`applyArgs :: function -> attrs -> any`

So calling a partial `applyArgs function function` is an error. The message about infinite recursion is misleading but you'd get the same error with `let r = ( { a, b }: { b = 1; a = b + 1; } ) r; in r`. The evaluator is griping in an unhelpful but technically accurate way.
