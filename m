From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/30] rocm-related: 5.4.X -> 5.7.0
Date: Thu, 05 Oct 2023 00:17:08 +0000
Message-ID: <258328.c1747827955@nixpkgs.nixlore.dev>
In-Reply-To: <258328@nixpkgs.nixlore.dev>
References: <258328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258328#issuecomment-1747827955
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > At some point after `rocFFT` 5.5, the huge `rocfft-device-X.so` files are no longer generated, but instead we have a somewhat bigger kernel cache. If the output limit is still 3GB we should be alright.
> 
> 🎉 Hooray! Yeah ran into the same thing when trying to build this locally last night - makes maintenance for rocfft a lot simpler 😊
> 
> I think we still might want to keep `gpuTargets` as an option though:
> 
> ```diff
> diff --git a/pkgs/development/rocm-modules/5/rocfft/default.nix b/pkgs/development/rocm-modules/5/rocfft/default.nix
> index 5325744540b5..ac50318622ce 100644
> --- a/pkgs/development/rocm-modules/5/rocfft/default.nix
> +++ b/pkgs/development/rocm-modules/5/rocfft/default.nix
> @@ -14,6 +14,7 @@
>  , gtest
>  , openmp
>  , rocrand
> +, gpuTargets ? [ ]
>  }:
>  
>  stdenv.mkDerivation (finalAttrs: {
> @@ -45,6 +46,8 @@ stdenv.mkDerivation (finalAttrs: {
>      "-DCMAKE_INSTALL_BINDIR=bin"
>      "-DCMAKE_INSTALL_LIBDIR=lib"
>      "-DCMAKE_INSTALL_INCLUDEDIR=include"
> +  ] ++ lib.optionals (gpuTargets != [ ]) [
> +    "-DAMDGPU_TARGETS=${lib.concatStringsSep ";" gpuTargets}"
>    ];
>  
>    passthru = {
> ```

Done.
