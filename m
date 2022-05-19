From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/types: allow custom `submoduleWith` descriptions
Date: Thu, 19 May 2022 15:03:50 +0000
Message-ID: <173621.rc877184487@nixpkgs.nixlore.dev>
In-Reply-To: <173621.rc877113191@nixpkgs.nixlore.dev>
References: <173621@nixpkgs.nixlore.dev> <173621.rc877113191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173621#discussion_r877184487
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/trivial.nix b/lib/trivial.nix
> @@ -103,6 +103,9 @@ rec {
>    /* bitwise “not” */
>    bitNot = builtins.sub (-1);
>  
> +  /* A variant of the `or` keyword that works with `null` values. */
> +  maybe = x: y: if x != null then x else y;

`if x != null then x else y` is about as descriptive as it gets, it's easier to adapt to new requirements and it's faster.

I like combinators as much as you do, but we don't have the luxuries of Haskell here.
