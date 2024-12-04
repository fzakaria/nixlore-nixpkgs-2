From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] doc: Document disabling cargo phases in Rust builds
Date: Wed, 04 Dec 2024 06:21:51 +0000
Message-ID: <247035.rc1868782249@nixpkgs.nixlore.dev>
In-Reply-To: <247035.patch.0b55a4f0d4da@nixpkgs.nixlore.dev>
References: <247035@nixpkgs.nixlore.dev> <247035.patch.0b55a4f0d4da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247035#discussion_r1868782249
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/rust.section.md b/doc/languages-frameworks/rust.section.md
> @@ -397,9 +397,13 @@ In this scenario, the `checkPhase` will be ran in `debug` mode as well.
> [...]
>  In these cases, it's recommended to override the `buildPhase`/`installPhase`/`checkPhase`.
> -
>  Otherwise, some steps may fail because of the modified directory structure of `target/`.
>  
> +If you want to run hooks from other build systems, instead of overriding the phases,
> +you can set `dontCargoBuild`/`dontCargoInstall`/`dontCargoCheck` to `true` to
> +use the [default phases from `stdenv`](#sec-stdenv-phases), which execute make
> +targets and can be controlled by various variables in the derivation.

```suggestion
If you have to use build system other than cargo, instead of overriding the phases,
you can set `dontCargoBuild`/`dontCargoInstall`/`dontCargoCheck` to `true` to
use the [default phases from `stdenv`](#sec-stdenv-phases).
```
