From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hackage2nix: Split configuration, auto disable hydra builds
Date: Thu, 06 May 2021 14:48:46 +0000
Message-ID: <121839.rc627490335@nixpkgs.nixlore.dev>
In-Reply-To: <121839.rc627338911@nixpkgs.nixlore.dev>
References: <121839@nixpkgs.nixlore.dev> <121839.rc627338911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121839#discussion_r627490335
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/haskell/transitive-broken-packages.nix b/maintainers/scripts/haskell/transitive-broken-packages.nix
> @@ -0,0 +1,21 @@
> [...]
> +    builtins.filter (x: !isNull x) (
> +      lib.mapAttrsToList (
> +        k: v: if (builtins.tryEval (v.outPath or null)).success && lib.isDerivation v && !v.meta.broken then k else null
> +      ) x
> +    );
> +  brokenDeps = lib.subtractLists
> +    (getEvaluating pkgs.haskellPackages)
> +    (getEvaluating (nixpkgs { config.allowBroken = true; }).haskellPackages);

Sadly I don‘t think that will work. That would filter out everything that fails to eval.
That could be anything from missing specific haskell-lib-versions to asserts in our code.
