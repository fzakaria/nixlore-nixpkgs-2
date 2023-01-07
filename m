From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencolorio_1: fix output references
Date: Sat, 07 Jan 2023 19:57:08 +0000
Message-ID: <208429.rc1064041044@nixpkgs.nixlore.dev>
In-Reply-To: <208429.rc1061587825@nixpkgs.nixlore.dev>
References: <208429@nixpkgs.nixlore.dev> <208429.rc1061587825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208429#discussion_r1064041044
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/opencolorio/1.x.nix b/pkgs/development/libraries/opencolorio/1.x.nix
> @@ -33,7 +33,12 @@ stdenv.mkDerivation rec {
> [...]
>    postInstall = ''
> -    mkdir -p $bin/bin; mv $out/bin $bin/
> +    moveToOutput bin "$bin"
> +    moveToOutput cmake "$dev"
> +    moveToOutput OpenColorIOConfig.cmake "$dev"
> +
> +    substituteInPlace "$dev/cmake/OpenColorIO-release.cmake" \
> +      --replace "$out/bin" "$bin/bin"

> Did you _try_ this?

The suggestion? I never try those due to lack of time. If I would try them I might as well create a PR.

Edit: Now I know what you mean. I didn't read closely enough and thought one cmake file was modified.

The cmake file is still in the wrong place when checking the PR out as is.

```
 ➜ nix build opencolorio_1.dev

 ➜ tree result-dev
 result-dev ⇒ /nix/store/q859n8jgg7a3lgj2gzwzwd1wnn8jwwdi-opencolorio-1.1.1-dev
├──  cmake
│   ├──  OpenColorIO-release.cmake
│   └──  OpenColorIO.cmake
├──  include
│   └──  OpenColorIO
│       ├──  OpenColorABI.h
│       ├──  OpenColorIO.h
│       ├──  OpenColorTransforms.h
│       └──  OpenColorTypes.h
├──  lib
│   └──  pkgconfig
│       └──  OpenColorIO.pc
├──  nix-support
│   └──  propagated-build-inputs
└──  OpenColorIOConfig.cmake
```
