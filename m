From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tbb: Split into tbb_2020_3 and tbb_2021_8
Date: Tue, 21 Feb 2023 15:45:36 +0000
Message-ID: <216991.rc1113247213@nixpkgs.nixlore.dev>
In-Reply-To: <216991.rc1111581015@nixpkgs.nixlore.dev>
References: <216991@nixpkgs.nixlore.dev> <216991.rc1111581015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216991#discussion_r1113247213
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

> The default compiler version is not supported.

The way I understand "not supported" is when major work is required  to adapt the software to the environment. It's a very rare occasion when old `gcc` just works and new `gcc` requires major work to adapt. `gcc` usually provides flags to get behaviour of an old compiler even on new `gcc` versions (be it disabling warnings, forcing an older version of C standard and whatnot). Mixing compiler versions and getting unique bugs is a real possibilty to get undebuggable problems.

Looking at https://github.com/oneapi-src/oneTBB/pull/866 the fix is trivial to backport. I would say it does not warrant using an outdated compiler. If that is the only problem I can help tweaking the build to succeed on modern `gcc`.

> Not sure how to handle clang here.

Usually it requires a more complex condition, like `if stdenv.isClang then stdenv else gcc9Stdenv`. But once you in that territory it's frequently easier to just fix the package.
