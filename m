From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cffi: disable tests on aarch64-darwin
Date: Sun, 26 Dec 2021 08:45:45 +0000
Message-ID: <152166.rc775212627@nixpkgs.nixlore.dev>
In-Reply-To: <152166.rc775184343@nixpkgs.nixlore.dev>
References: <152166@nixpkgs.nixlore.dev> <152166.rc775184343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152166#discussion_r775212627
X-GitHub-Login: vcunat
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

I merged for now, as the tests weren't ran anyway until this staging-next iteration and this platform is idle on Hydra.  If you find a better fix, it can be added later.
