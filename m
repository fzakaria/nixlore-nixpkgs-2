From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tbb: install pkg-config file
Date: Tue, 11 May 2021 15:27:43 +0000
Message-ID: <122587.rc630283031@nixpkgs.nixlore.dev>
In-Reply-To: <122587.rc630274888@nixpkgs.nixlore.dev>
References: <122587@nixpkgs.nixlore.dev> <122587.rc630274888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122587#discussion_r630283031
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/tbb/default.nix b/pkgs/development/libraries/tbb/default.nix
> @@ -1,22 +1,46 @@
> -{ lib, stdenv, fetchFromGitHub, fixDarwinDylibNames, compiler ? if stdenv.cc.isClang then "clang" else null, stdver ? null }:
> +{ lib
> +, stdenv
> +, fetchurl
> +, fetchFromGitHub
> +, fixDarwinDylibNames
> +, compiler ? if stdenv.cc.isClang then "clang" else null
> +, stdver ? null

It comes from https://github.com/NixOS/nixpkgs/commit/49e66285b2795433dcf91f05ff884e6cd78bf2f7.

Maybe we could even just make it non-overridable, people can just use `overrideAttrs` instead of `override` if they really need it.
