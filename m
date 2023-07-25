From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.lists.allUnique: init
Date: Tue, 25 Jul 2023 21:44:00 +0000
Message-ID: <239722.rc1274150884@nixpkgs.nixlore.dev>
In-Reply-To: <239722.patch.66261e996125@nixpkgs.nixlore.dev>
References: <239722@nixpkgs.nixlore.dev> <239722.patch.66261e996125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239722#discussion_r1274150884
X-GitHub-Login: Stunkymonkey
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

@infinisil not sure if this is the perfect way... This is the first idea that came to my mind.
