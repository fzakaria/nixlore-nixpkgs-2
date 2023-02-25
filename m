From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.lists: add `takeWhile` and `dropWhile`
Date: Sat, 25 Feb 2023 00:39:11 +0000
Message-ID: <218106.rc1117829592@nixpkgs.nixlore.dev>
In-Reply-To: <218106.patch.6df339be4cc6@nixpkgs.nixlore.dev>
References: <218106@nixpkgs.nixlore.dev> <218106.patch.6df339be4cc6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218106#discussion_r1117829592
X-GitHub-Login: pennae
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

nix lists are sized eagerly, so this will have quadratic complexity (which should be avoided!)  you're much better off searching for the split index and going from there.

however, are these *needed*? nix doesn't have a concept of streams like haskell does, so they're a lot less useful from the start. adding functions just because they *might* be useful, without a use in mind, may be more maintenance (and runtime) burden than it's worth.
