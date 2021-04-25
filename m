From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add build target support
Date: Sun, 25 Apr 2021 07:15:53 +0000
Message-ID: <120249.rc619764772@nixpkgs.nixlore.dev>
In-Reply-To: <120249.patch.ba354d5ad802@nixpkgs.nixlore.dev>
References: <120249@nixpkgs.nixlore.dev> <120249.patch.ba354d5ad802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120249#discussion_r619764772
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/lib.nix b/pkgs/development/haskell-modules/lib.nix
> @@ -196,6 +196,16 @@ rec {
>    appendPatch = drv: x: appendPatches drv [x];
>    appendPatches = drv: xs: overrideCabal drv (drv: { patches = (drv.patches or []) ++ xs; });
>  
> +  /* Set a specific build target instead of compiling all targets in the package.
> +   * For example, imagine we have a .cabal file with a library, and 2 executables "dev" and "server".
> +   * We can build only "server" and not wait on the compilation of "dev" by useing setBuildTarget as follows:

```suggestion
   * We can build only "server" and not wait on the compilation of "dev" by using setBuildTarget as follows:
```
