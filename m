From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib/types.nix: listOf.check needs to check the elements
Date: Sun, 05 Jun 2022 07:16:40 +0000
Message-ID: <173568.rc889659122@nixpkgs.nixlore.dev>
In-Reply-To: <173568.rc889178516@nixpkgs.nixlore.dev>
References: <173568@nixpkgs.nixlore.dev> <173568.rc889178516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173568#discussion_r889659122
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -395,10 +395,12 @@ rec {
>        merge = mergeEqualOption;
>      };
>  
> -    listOf = elemType: mkOptionType rec {
> +    # NixOS apparently has a different notion of "type" than nix(lang)
> +    # does; see discussion in GH #173568

I would be happy to include complete URLs, and will do so in the future.  It wasn't laziness.  Some people get cranky about big long URLs messing up the line-wrapping in multi-line comments.  Other people insist on prefixing issue numbers to identify the bugtracker (BZ for Bugzilla, etc) in case the project migrates from one to another in the future.  Personally, I don't have strong feelings about any of these things, and just go along with the prevailing trend.  Now that I know, my future PRs which reference github issues from a comment will use a complete URL.

Regarding the part of the comment before the question mark:

> Is this the type of comment you would like to have in your code base?

It is highly non-obvious that `types.nix` uses a different definition of "list of `<type>`" than the Nix language definition does.  I do think that non-obvious departures should be documented with comments.  Is it documented somewhere else?
