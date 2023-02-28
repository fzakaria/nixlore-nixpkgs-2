From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.lists: add `takeWhile` and `dropWhile`
Date: Tue, 28 Feb 2023 17:13:37 +0000
Message-ID: <218106.rc1120456593@nixpkgs.nixlore.dev>
In-Reply-To: <218106.rc1117829592@nixpkgs.nixlore.dev>
References: <218106@nixpkgs.nixlore.dev> <218106.rc1117829592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218106#discussion_r1120456593
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/lists.nix b/lib/lists.nix
> @@ -582,6 +582,38 @@ rec {
> [...]
> +       => [ 1 2 ]
> +       takeWhile (x: elem x ["a" "b"]) [ "a" "a" "b" "c" "a" ]
> +       => [ "a" "a" "b" ]
> +  */
> +  takeWhile = pred: list:
> +    if list == [] || !(pred (head list))
> +      then []
> +      else [ (head list) ] ++ (takeWhile pred (tail list));

> Assuming `builtins.genlist` is $\mathcal{O}(n)$ and `builtins.elemAt` $\mathcal{O}(1)$, I believe the newly pushed implementation should be $\mathcal{O}(n)$.

Seems correct.

> I think they express the programmers intent very clearly when working with things like port ranges

How would you use this with port ranges? If you're going to `takeWhile (x: x < n)`, wouldn't `filter` be more robust? In the module system, we generally assume that list items can appear in any order, because we don't want to depend on the ordering that follows from the actually rather awkward `imports` resolution.

> parsing config

I don't think they're suitable for parsing anything non-trivial, because the _n_ in O(_n_) is the size of the (large) returned value instead of the characters dropped. This makes repeated `dropWhile` perform in O(n²).
