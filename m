From: "bb010g" <bb010g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lib/lists: introduce ifilter0, uniqBy, uniq, and fastUnique
Date: Wed, 14 Apr 2021 23:56:15 +0000
Message-ID: <119286.rc613658443@nixpkgs.nixlore.dev>
In-Reply-To: <119286.rc612360668@nixpkgs.nixlore.dev>
References: <119286@nixpkgs.nixlore.dev> <119286.rc612360668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119286#discussion_r613658443
X-GitHub-Login: bb010g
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

Almost all the complexity here has been split out into the `ifilter0` function, so you'll want to review the names & comments there.
