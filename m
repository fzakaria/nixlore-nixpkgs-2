From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/python: Adds workarounds for building extensions on Darwin
Date: Fri, 05 May 2023 07:45:19 +0000
Message-ID: <225937.rc1185791848@nixpkgs.nixlore.dev>
In-Reply-To: <225937.patch.49024fff829d@nixpkgs.nixlore.dev>
References: <225937@nixpkgs.nixlore.dev> <225937.patch.49024fff829d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225937#discussion_r1185791848
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -1117,6 +1117,61 @@ with import <nixpkgs> {};
> [...]
> +
> +```nix
> +{ lib, stdenv, buildPythonPackage, darwin }:
> +
> +buildPythonPackage rec {
> +
> +  # Include C++ standard library
> +  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.isDarwin "-I${lib.getDev libcxx}/include/c++/v1";

It should probably be moved below `nativeBuildInputs`.
