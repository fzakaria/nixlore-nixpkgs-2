From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.lists.allUnique: init
Date: Sun, 25 Jun 2023 17:05:26 +0000
Message-ID: <239722.rc1241239702@nixpkgs.nixlore.dev>
In-Reply-To: <239722.rc1241186661@nixpkgs.nixlore.dev>
References: <239722@nixpkgs.nixlore.dev> <239722.rc1241186661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239722#discussion_r1241239702
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/lists.nix b/lib/lists.nix
> @@ -687,6 +687,32 @@ rec {
>     */
>    unique = foldl' (acc: e: if elem e acc then acc else acc ++ [ e ]) [];
>  
> +
> +  /* Check if list contains only unique elements. O(n) complexity.

the fold state is a pair of (no consecutive equals found, last element seen). it's initialized to `(true, (function))` because the empty list is unique and functions compare non-equal to all values\*. applying the fold to a sorted list then returns `(true, _)` iff there are no duplicate values.

\*: except that `==` compares all copies of any given function *value* equal. this function value is unique (by being created from an inline lambda when allUnique is called) and does not escape, thus can't be part of the list, thus won't interfere with the result. using any other value that is guaranteed not-equal to the first list element works just as well, but requires inspecting the list for length and first element.
