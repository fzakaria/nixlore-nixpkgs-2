From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.lists: add `takeWhile` and `dropWhile`
Date: Mon, 27 Feb 2023 13:10:14 +0000
Message-ID: <218106.rc1118715113@nixpkgs.nixlore.dev>
In-Reply-To: <218106.rc1117829592@nixpkgs.nixlore.dev>
References: <218106@nixpkgs.nixlore.dev> <218106.rc1117829592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218106#discussion_r1118715113
X-GitHub-Login: infinisil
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

@roberth I'm pretty @pennae meant that the entire function becomes $\mathcal{O}(n²)$ :slightly_smiling_face:
