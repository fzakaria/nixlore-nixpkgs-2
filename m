From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.lists: add `takeWhile` and `dropWhile`
Date: Tue, 28 Feb 2023 14:43:14 +0000
Message-ID: <218106.rc1120177151@nixpkgs.nixlore.dev>
In-Reply-To: <218106.rc1117829592@nixpkgs.nixlore.dev>
References: <218106@nixpkgs.nixlore.dev> <218106.rc1117829592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218106#discussion_r1120177151
X-GitHub-Login: h7x4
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

Assuming `builtins.genlist` is $\mathcal{O}(n)$ and `builtins.elemAt` $\mathcal{O}(1)$, I believe the newly pushed implementation should be $\mathcal{O}(n)$.

As for whether they are needed, I think that these are useful when working with modules. While not *as* useful as they are with streams, and maybe not as useful as the other functions present either, I think they express the programmers intent very clearly when working with things like port ranges or parsing config for assertions.
