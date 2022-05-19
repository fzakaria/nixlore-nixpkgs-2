From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/types: allow custom `submoduleWith` descriptions
Date: Thu, 19 May 2022 14:11:20 +0000
Message-ID: <173621.rc877113191@nixpkgs.nixlore.dev>
In-Reply-To: <173621.r978661078@nixpkgs.nixlore.dev>
References: <173621@nixpkgs.nixlore.dev> <173621.r978661078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173621#discussion_r877113191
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

This isn't Haskell's `maybe`, and it doesn't help readability at all, and this isn't even `Maybe` but "Nullable", which, crucially, can not have a type allowing `null` as its type argument, making it a very leaky abstraction. We really must not think about `null` as `Nothing :: Maybe a`.

Furthermore, your change doesn't need this function. Please remove it.
