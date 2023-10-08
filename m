From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] MPI related packages: use multiple outputs
Date: Sun, 08 Oct 2023 19:10:05 +0000
Message-ID: <259736.rc1349762945@nixpkgs.nixlore.dev>
In-Reply-To: <259736.rc1349747781@nixpkgs.nixlore.dev>
References: <259736@nixpkgs.nixlore.dev> <259736.rc1349747781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259736#discussion_r1349762945
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openmpi/default.nix b/pkgs/development/libraries/openmpi/default.nix
> @@ -66,13 +68,13 @@ in stdenv.mkDerivation rec {
> [...]
> +    ++ lib.optionals fabricSupport [ "--with-psm2=${lib.getDev libpsm2}" "--with-libfabric=${lib.getDev libfabric}" ]
>      ;
>  
>    enableParallelBuilding = true;
>  
>    postInstall = ''
> -    rm -f $out/lib/*.la
> +    find $out/lib/ -name "*.la" -exec rm -f \{} \;

It actually has la files in `lib/` and the one in `lib/openmpi` (the old version just removed them):
```
result/lib/libmpi.la
result/lib/libmpi_usempif08.la
result/lib/libompitrace.la
result/lib/openmpi/libompi_dbg_msgq.la
result/lib/libmpi_usempi_ignore_tkr.la
result/lib/libmpi_mpifh.la
result/lib/liboshmem.la
result/lib/libopen-pal.la
result/lib/libmpi_cxx.la
result/lib/libopen-rte.la
```

A far as I am aware, these libtool files are not needed for anything on Linux (or on Darwin). The idea here is to simply to reduce the output size/number of files in the output.
