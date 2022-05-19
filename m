From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/types: allow custom `submoduleWith` descriptions
Date: Thu, 19 May 2022 14:58:53 +0000
Message-ID: <173621.rc877178654@nixpkgs.nixlore.dev>
In-Reply-To: <173621.rc877113191@nixpkgs.nixlore.dev>
References: <173621@nixpkgs.nixlore.dev> <173621.rc877113191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173621#discussion_r877178654
X-GitHub-Login: ncfavier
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

I'm happy to remove it if we can't find an agreement, but I do feel like this is a pattern worth simplifying (if only to avoid duplicating `x`).

How about a more descriptive name like `ifNull x y`?
