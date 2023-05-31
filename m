From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] [WIP] File set combinators
Date: Wed, 31 May 2023 17:35:46 +0000
Message-ID: <222981.rc1212069428@nixpkgs.nixlore.dev>
In-Reply-To: <222981.rc1210210507@nixpkgs.nixlore.dev>
References: <222981@nixpkgs.nixlore.dev> <222981.rc1210210507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222981#discussion_r1212069428
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/functions/fileset.section.md b/doc/functions/fileset.section.md
> @@ -0,0 +1,206 @@
> [...]
> +```nix
> +./non-existent
> +```
> +```
> +error: lib.fileset.trace: Expected second argument "/home/user/my/project/non-existent" to be a path that exists, but it doesn't.
> +```
> +
> +File sets can be composed using the functions [`union`](#function-library-lib.fileset.union) (and the list-based equivalent [`unions`](#function-library-lib.fileset.unions)), [`intersect`](#function-library-lib.fileset.intersect) (and the list-based equivalent [`intersects`](#function-library-lib.fileset.intersects)) and [`difference`](#function-library-lib.fileset.difference), the most useful of which are [`unions`](#function-library-lib.fileset.unions) and [`difference`](#function-library-lib.fileset.difference):

I adapted this from Haskell's `Data.Set` functions, which also features [`union`](https://hackage.haskell.org/package/containers-0.6.7/docs/Data-Set.html#v:union) and [`unions`](https://hackage.haskell.org/package/containers-0.6.7/docs/Data-Set.html#v:unions).

We could also read `unions [ a b c ]` as `union a (union b c)`, which then does have multiple `union`s, though that's a bit of a stretch.

Do you perhaps have any suggestions for better names? `unions` is probably one of the most useful functions, so I like how it's currently fairly short.
