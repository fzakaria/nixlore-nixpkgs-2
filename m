From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openpgl: Fix aarch64 compilation build failure
Date: Fri, 13 Oct 2023 22:44:06 +0000
Message-ID: <260926.rc1358922065@nixpkgs.nixlore.dev>
In-Reply-To: <260926.patch.24a2adf6dcbe@nixpkgs.nixlore.dev>
References: <260926@nixpkgs.nixlore.dev> <260926.patch.24a2adf6dcbe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260926#discussion_r1358922065
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openpgl/package.nix b/pkgs/by-name/op/openpgl/package.nix
> @@ -31,6 +31,10 @@ stdenv.mkDerivation (finalAttrs: {
>      "-DTBB_ROOT=${tbb.out}"
>    ];
>  
> +  preBuild = lib.optionals stdenv.isAarch64 ''
> +    NIX_CFLAGS_COMPILE="-flax-vector-conversions $NIX_CFLAGS_COMPILE"
> +  '';

Does the following work?

```suggestion
  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.isAarch64 "-flax-vector-conversions";
```
