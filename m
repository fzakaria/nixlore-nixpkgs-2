From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: generate deterministic manifest
Date: Tue, 08 Dec 2020 09:21:10 +0000
Message-ID: <106284.rc538169588@nixpkgs.nixlore.dev>
In-Reply-To: <106284.rc537853389@nixpkgs.nixlore.dev>
References: <106284@nixpkgs.nixlore.dev> <106284.rc537853389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106284#discussion_r538169588
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/rustc.nix b/pkgs/development/compilers/rust/rustc.nix
> @@ -141,6 +141,12 @@ in stdenv.mkDerivation rec {
>      python x.py dist rustc-dev
>      tar xf build/dist/rustc-dev*tar.gz
>      cp -r rustc-dev*/rustc-dev*/lib/* $out/lib/
> +    rm $out/lib/rustlib/install.log
> +    for m in $out/lib/rustlib/manifest-rust*
> +    do
> +      mv $m .
> +      sort $(basename $m)> $out/lib/rustlib/$(basename $m)

I think coreutils/sort will create temporary files and allocate is sort buffer according to available main memory to counter that: https://github.com/coreutils/coreutils/blob/master/src/sort.c#L1462
