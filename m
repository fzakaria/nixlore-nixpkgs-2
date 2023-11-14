From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.lists.allUnique: init
Date: Tue, 14 Nov 2023 08:32:45 +0000
Message-ID: <239722.rc1392183443@nixpkgs.nixlore.dev>
In-Reply-To: <239722.rc1274150884@nixpkgs.nixlore.dev>
References: <239722@nixpkgs.nixlore.dev> <239722.rc1274150884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239722#discussion_r1392183443
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/lists.nix b/lib/lists.nix
> @@ -687,6 +687,47 @@ rec {
> [...]
> +       sortUnique [ 3 2 4 1 ]
> +       => false
> +       sortUnique [ 3 2 3 4 ]
> +       => true
> +   */
> +  sortUnique = lst:
> +    let sortedList = lib.sort builtins.lessThan lst; in
> +      (lib.foldl' (acc: e: {r = if e != acc.last then acc.r ++ [ e ] else acc.r; last = e;}) {r = []; last = (dummy: 0);} sortedList).r;

Hmm you're right this doesn't work. And refactoring your implementation I'm noticing that there's a `++ [ e ]` in a loop, which actually makes this still an $\mathcal{O}(n^2)$ implementation. I think we should have https://github.com/NixOS/nixpkgs/pull/214021 first so this can be nicer. I'll push that PR a bit
