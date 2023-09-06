From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ccacheStdenv: support cross compilation
Date: Wed, 06 Sep 2023 13:22:32 +0000
Message-ID: <249147.rc1317276813@nixpkgs.nixlore.dev>
In-Reply-To: <249147.rc1312400522@nixpkgs.nixlore.dev>
References: <249147@nixpkgs.nixlore.dev> <249147.rc1312400522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249147#discussion_r1317276813
X-GitHub-Login: chayleaf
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

this change broke ofborg eval
