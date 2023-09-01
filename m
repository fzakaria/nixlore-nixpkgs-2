From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ccacheStdenv: support cross compilation
Date: Fri, 01 Sep 2023 00:15:55 +0000
Message-ID: <249147.rc1312404961@nixpkgs.nixlore.dev>
In-Reply-To: <249147.rc1312400522@nixpkgs.nixlore.dev>
References: <249147@nixpkgs.nixlore.dev> <249147.rc1312400522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249147#discussion_r1312404961
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/ccache/default.nix b/pkgs/development/tools/misc/ccache/default.nix
> @@ -98,12 +98,12 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -        wrap clang
> -        wrap clang++
> +        wrap ${binutils.targetPrefix}cc
> +        wrap ${binutils.targetPrefix}c++
> +        wrap ${binutils.targetPrefix}gcc
> +        wrap ${binutils.targetPrefix}g++
> +        wrap ${binutils.targetPrefix}clang
> +        wrap ${binutils.targetPrefix}clang++

```suggestion
        wrap ${lib.optionalString unwrappedCC.targetConfig "${unwrappedCC.targetConfig}-"}cc
        wrap ${lib.optionalString unwrappedCC.targetConfig "${unwrappedCC.targetConfig}-"}c++
        wrap ${lib.optionalString unwrappedCC.targetConfig "${unwrappedCC.targetConfig}-"}gcc
        wrap ${lib.optionalString unwrappedCC.targetConfig "${unwrappedCC.targetConfig}-"}g++
        wrap ${lib.optionalString unwrappedCC.targetConfig "${unwrappedCC.targetConfig}-"}clang
        wrap ${lib.optionalString unwrappedCC.targetConfig "${unwrappedCC.targetConfig}-"}clang++
```
Should be something like this
Put it in a let
