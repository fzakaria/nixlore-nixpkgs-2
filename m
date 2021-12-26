From: "emilytrau" <emilytrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cffi: disable tests on aarch64-darwin
Date: Sun, 26 Dec 2021 01:23:13 +0000
Message-ID: <152166.rc775184343@nixpkgs.nixlore.dev>
In-Reply-To: <152166.patch.18fcfb980a99@nixpkgs.nixlore.dev>
References: <152166@nixpkgs.nixlore.dev> <152166.patch.18fcfb980a99@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152166#discussion_r775184343
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cffi/default.nix b/pkgs/development/python-modules/cffi/default.nix
> @@ -30,7 +30,9 @@ if isPyPy then null else buildPythonPackage rec {
>    NIX_CFLAGS_COMPILE = lib.optionalString stdenv.cc.isClang
>      "-Wno-unused-command-line-argument -Wno-unreachable-code -Wno-c++11-narrowing";
>  
> -  doCheck = !stdenv.hostPlatform.isMusl;
> +  # Lots of tests fail on aarch64-darwin due to "Cannot allocate write+execute memory":
> +  # * https://cffi.readthedocs.io/en/latest/using.html#callbacks
> +  doCheck = !stdenv.hostPlatform.isMusl && !(stdenv.isDarwin && stdenv.isAarch64);

I did some debugging on this issue. It's caused by nixpkg's build of libffi not being code-signed for this. I was able to work around this by linking cffi against libffi from the apple sdk. Here's my patch, it might be helpful (only tested on aarch64). https://github.com/angustrau/nixpkgs/commit/56c849180f69a6deea074842b302c19845f17053
