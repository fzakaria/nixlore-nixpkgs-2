From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add build target support
Date: Fri, 30 Apr 2021 13:57:40 +0000
Message-ID: <120249.rc623898244@nixpkgs.nixlore.dev>
In-Reply-To: <120249.patch.ba354d5ad802@nixpkgs.nixlore.dev>
References: <120249@nixpkgs.nixlore.dev> <120249.patch.ba354d5ad802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120249#discussion_r623898244
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/lib.nix b/pkgs/development/haskell-modules/lib.nix
> @@ -196,6 +196,16 @@ rec {
> [...]
> +  /* Set a specific build target instead of compiling all targets in the package.
> +   * For example, imagine we have a .cabal file with a library, and 2 executables "dev" and "server".
> +   * We can build only "server" and not wait on the compilation of "dev" by using setBuildTarget as follows:
> +   *
> +   *   setBuildTarget (callCabal2nix "thePackageName" thePackageSrc {}) "server"
> +   *
> +   */
> +  setBuildTargets = drv: xs: overrideCabal drv (drv: { buildTarget = lib.concatStringsSep " " xs; });

Replacing `buildTarget` with a list parameter called `buildTargets` would be nice, but I'm not sure to what extent `buildTarget` may be considered public API?
