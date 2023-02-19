From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc12: fix building foreign toolchain on aarch64-darwin
Date: Sun, 19 Feb 2023 14:44:01 +0000
Message-ID: <217058.rc1111250879@nixpkgs.nixlore.dev>
In-Reply-To: <217058.rc1111189161@nixpkgs.nixlore.dev>
References: <217058@nixpkgs.nixlore.dev> <217058.rc1111189161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217058#discussion_r1111250879
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/12/default.nix b/pkgs/development/compilers/gcc/12/default.nix
> @@ -64,7 +64,10 @@ let majorVersion = "12";
>          ../gnat-cflags-11.patch
>          ../gcc-12-gfortran-driving.patch
>          ../ppc-musl.patch
> -      ] ++ optional (stdenv.isDarwin && stdenv.isAarch64) (fetchpatch {
> +      ]
> +      # We only apply this patch when building a native toolchain for aarch64-darwin, as it breaks building
> +      # a foreign one: https://github.com/iains/gcc-12-branch/issues/18
> +      ++ optional (stdenv.isDarwin && stdenv.isAarch64 && buildPlatform == targetPlatform) (fetchpatch {

Agreed. Thanks.
