From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.lists.allUnique: init
Date: Sun, 25 Jun 2023 14:24:27 +0000
Message-ID: <239722.rc1241202978@nixpkgs.nixlore.dev>
In-Reply-To: <239722.rc1241186661@nixpkgs.nixlore.dev>
References: <239722@nixpkgs.nixlore.dev> <239722.rc1241186661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239722#discussion_r1241202978
X-GitHub-Login: Stunkymonkey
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

> attrset merge alone is O(n)

i did not expect that. Thought it would be O(1).

But then i agree, that this is not really useful.
Would we be better of just calculating the unique list and comparing the length of the calculated and the original one?
