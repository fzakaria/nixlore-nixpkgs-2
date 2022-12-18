From: "alex-ameen" <alex-ameen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lib: add apply and callWith
Date: Sun, 18 Dec 2022 18:08:04 +0000
Message-ID: <206619.rc1051643602@nixpkgs.nixlore.dev>
In-Reply-To: <206619.rc1051501050@nixpkgs.nixlore.dev>
References: <206619@nixpkgs.nixlore.dev> <206619.rc1051501050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206619#discussion_r1051643602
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

Agreed that this has some overlap with `lazyFunction` ( I like your style, https://github.com/aakropotkin/ak-nix/blob/7242b7d7c49037700def339ea232d594b67dcd7c/lib/funk.nix#L346 there's no denying that we've got similar taste ); but my goal with this routine was intentionally limited to filtering a set of `auto` args rather than making them lazy ( which is just a side effect ).

If you've got any recommendations to avoid stepping on each others toes let me know. We wouldn't want to add redundant routines and you definitely beat me to the punch with this PR in October.
