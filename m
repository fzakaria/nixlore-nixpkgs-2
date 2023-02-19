From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc12: fix building foreign toolchain on aarch64-darwin
Date: Sun, 19 Feb 2023 08:13:03 +0000
Message-ID: <217058.rc1111189161@nixpkgs.nixlore.dev>
In-Reply-To: <217058.patch.90b4570ab50c@nixpkgs.nixlore.dev>
References: <217058@nixpkgs.nixlore.dev> <217058.patch.90b4570ab50c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217058#discussion_r1111189161
X-GitHub-Login: trofi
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

Minor nit: expressing a native toolchain would be `buildPlatform == hostPlatform && hostPlatform == targetPlatform`. I don't think you can easily violate it with `nixpkgs`. But I think it expresses intent in a more straightforward way.

Worth an extra test as it is a bit more strict than, say, `buildPlatform.config == hostPlatform.config && hostPlatform.config == targetPlatform.config`.
