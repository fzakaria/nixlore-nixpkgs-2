From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] ghc: mark broken for musl + integer-simple builds
Date: Sat, 17 Jul 2021 10:00:53 +0000
Message-ID: <130441.rc671666390@nixpkgs.nixlore.dev>
In-Reply-To: <130441.patch.be8d8a9efba3@nixpkgs.nixlore.dev>
References: <130441@nixpkgs.nixlore.dev> <130441.patch.be8d8a9efba3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130441#discussion_r671666390
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/8.10.4.nix b/pkgs/development/compilers/ghc/8.10.4.nix
> @@ -309,6 +309,14 @@ stdenv.mkDerivation (rec {
> [...]
> +
> +    # integer-simple builds broken when compiling with musl.
> +    # See https://github.com/NixOS/nixpkgs/pull/129606#issuecomment-881323743.
> +    broken = enableIntegerSimple && targetPlatform.isMusl;
> +    hydraPlatforms =
> +      if enableIntegerSimple && targetPlatform.isMusl
> +      then lib.platforms.none
> +      else ghc.meta.platforms;

This is almost certainly incorrect and should not be merged as-is.

Two problems with this:

1. For `broken`, I couldn't figure out what the logic should be.

    I think that GHC is broken when:
    - you're using `integer-simple`
    - you're compiling with `musl`
    - you're _not_ linking libraries statically

    On Hydra, jobs like `pkgsMusl.haskell.compiler.integer-simple.{ghc884,ghc8104,ghc901}.x86_64-linux` are failing to compile, which should match this configuration.
    
    However, I think GHC is building correctly when:
    - you're using `integer-simple`
    - you're compiling with `musl`
    - you _are_ linking libraries statically
    
    On Hydra, jobs like `pkgsStatic.haskell.packages.integer-simple.ghc8104.{hello,lens,random}.x86_64-linux` are build successfully (which should be using a GHC that matches this configuration).
    
    Is there some easy way to check whether or not libraries are being linked statically?

2.  I imagine `hydraPlatforms` is just incorrect here.  It'd probably be better just remove the things we know not to be working in `release-haskell.nix`.
