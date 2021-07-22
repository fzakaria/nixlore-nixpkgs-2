From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] ghc: mark broken for musl + integer-simple builds
Date: Thu, 22 Jul 2021 13:58:06 +0000
Message-ID: <130441.rc674821093@nixpkgs.nixlore.dev>
In-Reply-To: <130441.patch.be8d8a9efba3@nixpkgs.nixlore.dev>
References: <130441@nixpkgs.nixlore.dev> <130441.patch.be8d8a9efba3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130441#discussion_r674821093
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/8.10.4.nix b/pkgs/development/compilers/ghc/8.10.4.nix
> @@ -309,6 +309,10 @@ stdenv.mkDerivation (rec {
>      maintainers = with lib.maintainers; [ marcweber andres peti ];
>      timeout = 24 * 3600;
>      inherit (ghc.meta) license platforms;
> +
> +    # integer-simple builds broken when compiling with non-static musl.
> +    # See https://github.com/NixOS/nixpkgs/pull/129606#issuecomment-881323743.
> +    broken = enableIntegerSimple && targetPlatform.isMusl && !targetPlatform.isStatic;

Okay, so I think I gave you wrong advice on this since [I was confused](https://github.com/NixOS/nixpkgs/pull/129289#discussion_r672717668) about `pkgsMusl`: In contrast to `pkgsStatic` it compiles *natively* using musl, so also `buildPackages` uses musl:

```
nix-repl> pkgsMusl.buildPackages.stdenv.hostPlatform.isMusl
true

nix-repl> pkgsStatic.buildPackages.stdenv.hostPlatform.isMusl
false
```

This means that the problem is not the target platform *of* GHC, but its host platform. The result is a simpler condition:

```suggestion
    # integer-simple builds are broken when GHC links against musl.
    # See https://github.com/NixOS/nixpkgs/pull/129606#issuecomment-881323743.
    broken = enableIntegerSimple && hostPlatform.isMusl;
```
