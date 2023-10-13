From: "the-furry-hubofeverything" <the-furry-hubofeverything@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openpgl: Fix aarch64 compilation build failure
Date: Fri, 13 Oct 2023 23:06:19 +0000
Message-ID: <260926.rc1358950083@nixpkgs.nixlore.dev>
In-Reply-To: <260926.rc1358922065@nixpkgs.nixlore.dev>
References: <260926@nixpkgs.nixlore.dev> <260926.rc1358922065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260926#discussion_r1358950083
X-GitHub-Login: the-furry-hubofeverything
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

I think so. I'll implement the change
