From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] ghc: mark broken for musl + integer-simple builds
Date: Sat, 17 Jul 2021 10:32:05 +0000
Message-ID: <130441.rc671669486@nixpkgs.nixlore.dev>
In-Reply-To: <130441.rc671666390@nixpkgs.nixlore.dev>
References: <130441@nixpkgs.nixlore.dev> <130441.rc671666390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130441#discussion_r671669486
X-GitHub-Login: sternenseemann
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

> Is there some easy way to check whether or not libraries are being linked statically?

`targetPlatform.isStatic`

> I imagine hydraPlatforms is just incorrect here. It'd probably be better just remove the things we know not to be working in release-haskell.nix.

Agreed, at the very least make `meta` into a `rec` set and do:

```
  ${if broken then "hydraPlatforms" else null} = lib.platforms.none;
```

or something like that.
