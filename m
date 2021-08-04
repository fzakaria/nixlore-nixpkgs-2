From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] boost: use b2 from boost-build for building
Date: Wed, 04 Aug 2021 11:57:55 +0000
Message-ID: <132597.rc682547475@nixpkgs.nixlore.dev>
In-Reply-To: <132597.patch.43e0f0688a19@nixpkgs.nixlore.dev>
References: <132597@nixpkgs.nixlore.dev> <132597.patch.43e0f0688a19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132597#discussion_r682547475
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/boost/generic.nix b/pkgs/development/libraries/boost/generic.nix
> @@ -173,13 +179,13 @@ stdenv.mkDerivation {
>    configureFlags = [
>      "--includedir=$(dev)/include"
>      "--libdir=$(out)/lib"
> +    "--with-bjam=b2" # prevent bootstrapping b2 in configurePhase
>    ] ++ optional enablePython "--with-python=${python.interpreter}"
> -    ++ [ (if stdenv.hostPlatform == stdenv.buildPlatform then "--with-icu=${icu.dev}" else "--without-icu") ]
> -    ++ optional (toolset != null) "--with-toolset=${toolset}";
> +    ++ [ (if stdenv.hostPlatform == stdenv.buildPlatform then "--with-icu=${icu.dev}" else "--without-icu") ];

```suggestion
    ++ [ (if stdenv.hostPlatform == stdenv.buildPlatform then "--with-icu=${lib.getDev icu}" else "--without-icu") ];
```
