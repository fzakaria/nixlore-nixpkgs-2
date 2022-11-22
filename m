From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix: updating all-cabal-hashes do not invalidate callHackage
Date: Tue, 22 Nov 2022 18:44:52 +0000
Message-ID: <194753.rc1029707380@nixpkgs.nixlore.dev>
In-Reply-To: <194753.rc1015694842@nixpkgs.nixlore.dev>
References: <194753@nixpkgs.nixlore.dev> <194753.rc1015694842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194753#discussion_r1029707380
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/lib/default.nix b/pkgs/development/haskell-modules/lib/default.nix
> @@ -354,4 +354,32 @@ rec {
> [...]
> +  # haskell.lib.collectAllCabal2nixDeriver ((haskellPackages.ghcWithPackages
> +  #  (p: [ p.aeson p.generic-lens (p.callHackage "PyF" "0.11.0.0" { }) ])).paths)
> +  # ```
> +
> +  collectAllCabal2nixDeriver = drvs: pkgs.linkFarmFromDrvs "all-cabal2nix-deriver"
> +    (builtins.filter (x: x!= null)
> +      (builtins.map (x: x.passthru.cabal2nixDeriver or null)
> +        (lib.closePropagation drvs)));

Are you targeting 21.11 still? In that case we need to backport as well (which still works), as branch-off happened.
