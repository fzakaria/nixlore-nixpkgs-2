From: "smaret" <smaret@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netcdf: disable tests on aarch64-darwin
Date: Sat, 09 Apr 2022 20:49:14 +0000
Message-ID: <167487.rc846679386@nixpkgs.nixlore.dev>
In-Reply-To: <167487.patch.4ac8a78cbb9a@nixpkgs.nixlore.dev>
References: <167487@nixpkgs.nixlore.dev> <167487.patch.4ac8a78cbb9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167487#discussion_r846679386
X-GitHub-Login: smaret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/netcdf/default.nix b/pkgs/development/libraries/netcdf/default.nix
> @@ -60,7 +60,7 @@ in stdenv.mkDerivation rec {
>      remove-references-to -t ${stdenv.cc} "$(readlink -f $out/lib/libnetcdf.settings)"
>    '';
>  
> -  doCheck = !mpiSupport;
> +  doCheck = !(mpiSupport || stdenv.isDarwin);

The tests seems to pass on x86_64-darwin, so that's probably better to disable them on aarch64-darwin only:

```
doCheck = !(mpiSupport || (stdenv.isDarwin && stdenv.isAarch64));
```
