From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.lists.allUnique: init
Date: Tue, 17 Oct 2023 22:42:58 +0000
Message-ID: <239722.rc1362894113@nixpkgs.nixlore.dev>
In-Reply-To: <239722.rc1274150884@nixpkgs.nixlore.dev>
References: <239722@nixpkgs.nixlore.dev> <239722.rc1274150884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239722#discussion_r1362894113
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

Something like `findFirst id false (zipListsWith (fst: snd: fst != snd) sortedList (drop 1 sortedList))` might be nicer
