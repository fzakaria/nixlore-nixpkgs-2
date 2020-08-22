From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] makeBinaryWrapper: create binary wrappers
Date: Sat, 22 Aug 2020 06:56:51 +0000
Message-ID: <95569.rc475056185@nixpkgs.nixlore.dev>
In-Reply-To: <95569.rc471128356@nixpkgs.nixlore.dev>
References: <95569@nixpkgs.nixlore.dev> <95569.rc471128356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95569#discussion_r475056185
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/nim/default.nix b/pkgs/development/compilers/nim/default.nix
> @@ -1,10 +1,12 @@
>  # based on https://github.com/nim-lang/Nim/blob/v0.18.0/.travis.yml
>  
> -{ stdenv, lib, fetchurl, makeWrapper, openssl, pcre, readline,
> -  boehmgc, sfml, sqlite }:
> +{ stdenv, lib, fetchurl, makeWrapper, openssl, pcre, readline
> +, boehmgc, sfml, sqlite
> +, minimal ? false

Using the Nim compiler for Nixpkgs cross-compilation is broken generally. We need to use a wrapper with compiler, but at least we can reuse a single `buildPackages` compiler binary for different host platforms. I will make a PR.
