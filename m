From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghc:8.10.2Binary bootstrap for 8.8 on aarch64 (NixOS#97407)
Date: Wed, 21 Oct 2020 00:43:51 +0000
Message-ID: <101214.rc508923285@nixpkgs.nixlore.dev>
In-Reply-To: <101214.patch.1c2ee215abdf@nixpkgs.nixlore.dev>
References: <101214@nixpkgs.nixlore.dev> <101214.patch.1c2ee215abdf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101214#discussion_r508923285
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/8.10.2-binary.nix b/pkgs/development/compilers/ghc/8.10.2-binary.nix
> @@ -82,14 +82,16 @@ stdenv.mkDerivation rec {
> [...]
>        find . -name integer-gmp.buildinfo \
>            -exec sed -i "s@extra-lib-dirs: @extra-lib-dirs: ${gmp.out}/lib@" {} \;
>      '' + stdenv.lib.optionalString stdenv.isDarwin ''
>        find . -name base.buildinfo \
>            -exec sed -i "s@extra-lib-dirs: @extra-lib-dirs: ${libiconv}/lib@" {} \;
> +    '' + stdenv.lib.optionalString stdenv.hostPlatform.isAarch64 ''
> +      find . -name package.conf.in \
> +          -exec sed -i "s@FFI_LIB_DIR@FFI_LIB_DIR ${numactl.out}/lib@g" {} \;

Could you add a short comment as to why this is needed?
