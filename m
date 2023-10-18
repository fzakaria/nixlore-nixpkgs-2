From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.lists.allUnique: init
Date: Wed, 18 Oct 2023 23:07:46 +0000
Message-ID: <239722.rc1364671399@nixpkgs.nixlore.dev>
In-Reply-To: <239722.rc1362888914@nixpkgs.nixlore.dev>
References: <239722@nixpkgs.nixlore.dev> <239722.rc1362888914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239722#discussion_r1364671399
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/lists.nix b/lib/lists.nix
> @@ -687,6 +687,47 @@ rec {
> [...]
> +
> +     Example:
> +       allUnique [ 3 2 3 4 ]
> +       => false
> +       allUnique [ 3 2 4 1 ]
> +       => true
> +   */
> +  allUnique = lst: (builtins.length (unique lst) == builtins.length lst);

I get the idea, but I am not much experienced...
Not sure if or "how to do" this lazy...
```
allUnique = list: (foldl' (acc: e: { r = !(elem e acc.seen) && acc.r; seen = acc.seen ++ [ e ]; } ) {seen = []; r= true;} list).r;
```
