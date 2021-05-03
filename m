From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lib/lists: introduce ifilter0, uniqBy, uniq, and fastUnique
Date: Mon, 03 May 2021 16:42:56 +0000
Message-ID: <119286.rc625215788@nixpkgs.nixlore.dev>
In-Reply-To: <119286.patch.5d25df5278ef@nixpkgs.nixlore.dev>
References: <119286@nixpkgs.nixlore.dev> <119286.patch.5d25df5278ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119286#discussion_r625215788
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/lists.nix b/lib/lists.nix
> @@ -95,25 +95,84 @@ rec {
> [...]
> +          prevNKept = keptNToNKept prevKeptN;
> +          # Find the next `nKept`, not `prevNKept` again.
> +          n = prevNKept + 1;
> +        in nToNKept n
> +      ; in genList keptNToNKeptUnmemoized keptLength;
> +      keptNToEKeptList = let keptNToEKeptUnmemoized = keptN:
> +        nToE (keptNToNKept keptN)
> +      ; in genList keptNToEKeptUnmemoized keptLength;

I'm not sure if these variable names and comments make it easier or harder to understand!

How about renaming
- `nToKeepList` -> `keepOrNot`
- `keptLength` -> `resultLength`
- `nToNKept` -> `nextResultIndex`
- `keptNToNKeptList` -> `resultIndices`
- `keptNToEKeptList` -> `result`

Also, how about adding some visuals:
```
Example: Filtering for only uppercase letters in [ "b" "A" "f" "B" "E" "c" ]

       unfiltered list indices: 0 1 2 3 4 5
      unfiltered list elements: b A f B E c
       include condition holds: - Y - Y Y -  -> result length is 3
                                               
         filtered list indices:   0   1 2
 unfiltered indices to include:   1   3 4
                                  ^   ^ ^
    traverse condition list to find   Continue traversing condition list after the
the first Y, return the index of it   previously included index to find the next Y
                                 
        filtered list elements:   A   B E
```
