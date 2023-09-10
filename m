From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgrok: 1.3.4 -> 1.4.0
Date: Sun, 10 Sep 2023 17:40:40 +0000
Message-ID: <250809.rc1320835304@nixpkgs.nixlore.dev>
In-Reply-To: <250809.rc1320512749@nixpkgs.nixlore.dev>
References: <250809@nixpkgs.nixlore.dev> <250809.rc1320512749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250809#discussion_r1320835304
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/pgrok/web.nix b/pkgs/tools/networking/pgrok/web.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +    npmDepsHash = "sha256-f4pDBoG6sTJE3aUknqUvHHpBR9KWo/B4YMrWHkGbvA8=";
> +
> +    # Upstream doesn't have a lockfile
> +    postPatch = ''
> +      cp ${./package-lock.json} ./package-lock.json
> +      substituteInPlace ./package.json \
> +        --replace "../cli/dist" "$out"

Upstream only has a pnpm lockfile, no package-lock.json and because of https://github.com/NixOS/nixpkgs/issues/231513#issuecomment-1642375998 i roll my own lockfile instead
