From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add build target support
Date: Sat, 01 May 2021 11:42:38 +0000
Message-ID: <120249.rc624498102@nixpkgs.nixlore.dev>
In-Reply-To: <120249.rc623898244@nixpkgs.nixlore.dev>
References: <120249@nixpkgs.nixlore.dev> <120249.rc623898244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120249#discussion_r624498102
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

As this hasn't been working properly until now, we probably can change stuff about it without to much problems, right?
