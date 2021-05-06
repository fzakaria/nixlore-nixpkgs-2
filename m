From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hackage2nix: Split configuration, auto disable hydra builds
Date: Thu, 06 May 2021 14:51:49 +0000
Message-ID: <121839.rc627493134@nixpkgs.nixlore.dev>
In-Reply-To: <121839.rc627338911@nixpkgs.nixlore.dev>
References: <121839@nixpkgs.nixlore.dev> <121839.rc627338911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121839#discussion_r627493134
X-GitHub-Login: sternenseemann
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

We don't have any asserts in `haskellPackages`, missing attributes is not a catchable eval error in any case so both our codes would fail to eval themselves.
