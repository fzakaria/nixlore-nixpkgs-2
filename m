From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lib/lists: introduce ifilter0, uniqBy, uniq, and fastUnique
Date: Mon, 03 May 2021 15:40:35 +0000
Message-ID: <119286.rc625176457@nixpkgs.nixlore.dev>
In-Reply-To: <119286.patch.5d25df5278ef@nixpkgs.nixlore.dev>
References: <119286@nixpkgs.nixlore.dev> <119286.patch.5d25df5278ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119286#discussion_r625176457
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/lists.nix b/lib/lists.nix
> @@ -95,25 +95,84 @@ rec {
> [...]
> +      nToE = elemAt list;
> +      # `nToKeep` maps `n` (a `list` index) to `keep` (whether a `list` element
> +      # `e` should be kept, according to `ipred`). Memoized.
> +      nToKeep = elemAt nToKeepList;
> +      nToKeepList = genList (n: ipred n (nToE n)) listLength;
> +      # `keptNToEKept` maps `keptN` (a `keptList` index) to `eKept` (a kept
> +      # `list` element). Our final result is this memoization, viewed as a list.
> +      keptList = keptNToEKeptList;

You can also just inline this, no need to define a variable the same as another variable.
