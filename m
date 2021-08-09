From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libint: cmake build and SSE
Date: Mon, 09 Aug 2021 13:24:23 +0000
Message-ID: <133258.rc685189168@nixpkgs.nixlore.dev>
In-Reply-To: <133258.rc685185074@nixpkgs.nixlore.dev>
References: <133258@nixpkgs.nixlore.dev> <133258.rc685185074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133258#discussion_r685189168
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libint/default.nix b/pkgs/development/libraries/libint/default.nix
> @@ -1,6 +1,6 @@
>  { lib, stdenv, fetchFromGitHub, autoconf, automake, libtool
> -, python3, perl, gmpxx, mpfr, boost, eigen, gfortran
> -, enableFMA ? false
> +, python3, perl, gmpxx, mpfr, boost, eigen, gfortran, cmake, ninja
> +, enableFMA ? false, enableAVX ? false

Cool, didn't know that this exists. :partying_face: How exactly would this behave? Say if hydra builds this and the hydra worker has AVX enabled, would it go into the cache like this? This again would break this package for a lot of hardware.
