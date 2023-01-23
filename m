From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libunistring: enableParallelChecking = false
Date: Mon, 23 Jan 2023 18:01:47 +0000
Message-ID: <211885.rc1084377739@nixpkgs.nixlore.dev>
In-Reply-To: <211885.patch.f81ab570496e@nixpkgs.nixlore.dev>
References: <211885@nixpkgs.nixlore.dev> <211885.patch.f81ab570496e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211885#discussion_r1084377739
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libunistring/default.nix b/pkgs/development/libraries/libunistring/default.nix
> @@ -37,7 +37,7 @@ stdenv.mkDerivation rec {
>          ./unistdio/test-u16-vasnprintf3.sh: line 16: ./test-u16-vasnprintf1: No such file or directory
>          FAIL unistdio/test-u16-vasnprintf3.sh (exit status: 1)
>    */
> -  enableParallelBuilding = false;
> +  enableParallelBuilding = !doCheck || (with stdenv; hostPlatform!=buildPlatform);

> Since parallelism bug appears to be in the tests

If only the tests can't handle parallelism, why not disable it just for them with `enableParallelChecking = false`?
