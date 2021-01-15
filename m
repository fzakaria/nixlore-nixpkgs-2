From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openldap: fix build if openssl or cyrus_sasl are overridden to null, add flag for cyrus_sasl, require openssl
Date: Fri, 15 Jan 2021 11:41:31 +0000
Message-ID: <108046.rc558252786@nixpkgs.nixlore.dev>
In-Reply-To: <108046.rc558238669@nixpkgs.nixlore.dev>
References: <108046@nixpkgs.nixlore.dev> <108046.rc558238669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108046#discussion_r558252786
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openldap/default.nix b/pkgs/development/libraries/openldap/default.nix
> @@ -54,19 +56,20 @@ stdenv.mkDerivation rec {
>      "moduledir=$(out)/lib/modules"
>    ];
>  
> -  # 1. Fixup broken libtool
> -  # 2. Libraries left in the build location confuse `patchelf --shrink-rpath`
> +  # 1. Libraries left in the build location confuse `patchelf --shrink-rpath`
>    #    Delete these to let patchelf discover the right path instead.
>    #    FIXME: that one can be removed when https://github.com/NixOS/patchelf/pull/98

Correction: the feature is in `nixpkgs` but the `patchelf` setup-hook doesn't use the `allowed-rpath-prefixes` option and there's no way to pass it as well.
