From: "bobrik" <bobrik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cffi: disable tests on aarch64-darwin
Date: Sun, 26 Dec 2021 01:22:26 +0000
Message-ID: <152166.rc775184293@nixpkgs.nixlore.dev>
In-Reply-To: <152166.rc775183827@nixpkgs.nixlore.dev>
References: <152166@nixpkgs.nixlore.dev> <152166.rc775183827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152166#discussion_r775184293
X-GitHub-Login: bobrik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cffi/default.nix b/pkgs/development/python-modules/cffi/default.nix
> @@ -30,7 +30,11 @@ if isPyPy then null else buildPythonPackage rec {
> [...]
>      "-Wno-unused-command-line-argument -Wno-unreachable-code -Wno-c++11-narrowing";
>  
> -  doCheck = !stdenv.hostPlatform.isMusl;
> +  # Lots of tests fail on aarch64-darwin due to "Cannot allocate write+execute memory":
> +  # * https://cffi.readthedocs.io/en/latest/using.html#callbacks
> +  doCheck = !stdenv.hostPlatform.isMusl && !(stdenv.isDarwin && stdenv.isAarch64);
> +
> +  pytestFlagsArray = ["--ignore=testing/cffi1/test_parse_c_type.py"];

This was my first attempt that shouldn't have made it here, removed.
