From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tbb: Split into tbb_2020_3 and tbb_2021_8
Date: Mon, 20 Feb 2023 07:44:41 +0000
Message-ID: <216991.rc1111581015@nixpkgs.nixlore.dev>
In-Reply-To: <216991.patch.7f6825d9447d@nixpkgs.nixlore.dev>
References: <216991@nixpkgs.nixlore.dev> <216991.patch.7f6825d9447d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216991#discussion_r1111581015
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/tbb/2020_3.nix b/pkgs/development/libraries/tbb/2020_3.nix
> @@ -0,0 +1,85 @@
> [...]
> +, gcc9Stdenv
> +, fetchurl
> +, fetchFromGitHub
> +, fixDarwinDylibNames
> +}:
> +
> +let
> +  stdenv = gcc9Stdenv;

~`boost` is a c++ library that encodes compiler version into it's function names to make sure ABI does not rebak yb accident.~ (EDIT: Gah, not sure why I thought it's about `boost`). I think it is crucial to use default compiler here (and frankly in every frequently used library C++ library in `nixpkgs`).

I would expect numerous build breakages when attempting to use it with a compiler different the one boost was built. Things will probably break even more if you build it on clang-based system.

Why do you need `gcc-9` here?
