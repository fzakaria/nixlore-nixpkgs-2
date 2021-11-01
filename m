From: "polykernel" <polykernel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/lists: mutuallyExclusive function optimization
Date: Mon, 01 Nov 2021 20:27:00 +0000
Message-ID: <144072.rc740507239@nixpkgs.nixlore.dev>
In-Reply-To: <144072.rc739971980@nixpkgs.nixlore.dev>
References: <144072@nixpkgs.nixlore.dev> <144072.rc739971980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144072#discussion_r740507239
X-GitHub-Login: polykernel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/lists.nix b/lib/lists.nix
> @@ -663,9 +663,6 @@ rec {
>    /* Test if two lists have no common element.
>       It should be slightly more efficient than (intersectLists a b == [])
>    */
> -  mutuallyExclusive = a: b:
> -    (builtins.length a) == 0 ||
> -    (!(builtins.elem (builtins.head a) b) &&
> -     mutuallyExclusive (builtins.tail a) b);
> +  mutuallyExclusive = a: b: length a == 0 || length b == 0 || foldl' (p: n: p && !(elem n b)) true b;

You are right, I definitely overlooked this. Thanks!
