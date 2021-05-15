From: "bb010g" <bb010g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lib/lists: introduce ifilter0, uniqBy, uniq, and fastUnique
Date: Sat, 15 May 2021 08:21:03 +0000
Message-ID: <119286.rc632914990@nixpkgs.nixlore.dev>
In-Reply-To: <119286.rc625215788@nixpkgs.nixlore.dev>
References: <119286@nixpkgs.nixlore.dev> <119286.rc625215788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119286#discussion_r632914990
X-GitHub-Login: bb010g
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

My idea with the naming was to keep it clear what type of data you were dealing with by using consistent "conversion" functions, especially when different index styles are being processed.

Visuals in the documentation is a good idea.
