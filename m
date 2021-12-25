From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: Fortran: disable stackprotector hardening on darwin aarch64
Date: Sat, 25 Dec 2021 13:15:07 +0000
Message-ID: <151983.rc775140101@nixpkgs.nixlore.dev>
In-Reply-To: <151983.rc775084606@nixpkgs.nixlore.dev>
References: <151983@nixpkgs.nixlore.dev> <151983.rc775084606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151983#discussion_r775140101
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
> @@ -245,12 +245,19 @@ stdenv.mkDerivation {
> [...]
>        ln -sv ${targetPrefix}gfortran $out/bin/${targetPrefix}g77
>        ln -sv ${targetPrefix}gfortran $out/bin/${targetPrefix}f77
>        export named_fc=${targetPrefix}gfortran
>      ''
> +    # Darwin aarch64 fortran compilations seem to fail otherwise, see:
> +    # https://github.com/NixOS/nixpkgs/issues/140041
> +    + (if (stdenvNoCC.isDarwin && stdenvNoCC.isAarch64) then ''
> +      export fortran_hardening="pic strictoverflow relro bindnow"

> Can we use a consistent naming for this?
> 
> https://github.com/NixOS/nixpkgs/blob/23b08bae5c508f7625b737446b65a590a5a722c6/pkgs/build-support/cc-wrapper/add-hardening.sh#L13

But the `strictprotector` hardening flag is not an "unsupported" flag, it's just causes a certain issue. Also I think the variable name should be distinguished from the variable "hardening_unsupported_flags" because it's a list specific to fortran.
