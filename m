From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lib/lists: introduce ifilter0, uniqBy, uniq, and fastUnique
Date: Tue, 13 Apr 2021 11:28:15 +0000
Message-ID: <119286.rc612360668@nixpkgs.nixlore.dev>
In-Reply-To: <119286.patch.5d25df5278ef@nixpkgs.nixlore.dev>
References: <119286@nixpkgs.nixlore.dev> <119286.patch.5d25df5278ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119286#discussion_r612360668
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/lists.nix b/lib/lists.nix
> @@ -633,6 +633,42 @@ rec {
> [...]
> +      isDupAt = elemAt isDupList;
> +      uniqLength = foldl' (acc: e: acc + (if e then 0 else 1)) 0 isDupList;
> +      uniqNList =
> +        let go = n: if isDupAt n then go (n + 1) else n; in
> +        genList (n: if n == 0 then 0 else go (uniqNAt (n - 1) + 1)) uniqLength;
> +      uniqNAt = elemAt uniqNList;
> +    in
> +    genList (n: listElemAt (uniqNAt n)) uniqLength;

This function definitely needs some comments for how it works, but this is seriously impressive how you achieved O(n) like that!
