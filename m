From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/lists: mutuallyExclusive function optimization
Date: Mon, 01 Nov 2021 05:54:17 +0000
Message-ID: <144072.rc739971980@nixpkgs.nixlore.dev>
In-Reply-To: <144072.patch.cd6397519fe8@nixpkgs.nixlore.dev>
References: <144072@nixpkgs.nixlore.dev> <144072.patch.cd6397519fe8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144072#discussion_r739971980
X-GitHub-Login: pennae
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

this always compares `b` to itself, did you mean `elem n a`?

also it can be optimized further to stop searching on the first match and for fewer operator applications:
```suggestion
  mutuallyExclusive = a: b: length a == 0 || ! builtins.any (v: builtins.elem v a) b;
```
