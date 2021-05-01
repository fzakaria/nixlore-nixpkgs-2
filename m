From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add build target support
Date: Sat, 01 May 2021 02:00:56 +0000
Message-ID: <120249.rc624361723@nixpkgs.nixlore.dev>
In-Reply-To: <120249.rc623898244@nixpkgs.nixlore.dev>
References: <120249@nixpkgs.nixlore.dev> <120249.rc623898244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120249#discussion_r624361723
X-GitHub-Login: cdepillabout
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

Ah, yeah, that is a good idea.  Although I'd argue that it shouldn't block this PR getting merged in as it currently as.

As for whether it would be considered a public API, I'm not sure.  I've wondered about that as well.  We have the functions in `pkgs/development/haskell-modules/lib.nix` that allow us to set the arguments in `generic-builder.nix`, but we don't have a function in `pkgs/development/haskell-modules/lib.nix` for _every_ argument in `generic-builder.nix`, so sometimes you have to set them directly.  It is also more convenient to set the arguments directly sometimes rather than going through the functions in pkgs/development/haskell-modules/lib.nix.
