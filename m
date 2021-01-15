From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openldap: fix build if openssl or cyrus_sasl are overridden to null, add flag for cyrus_sasl, require openssl
Date: Fri, 15 Jan 2021 11:37:16 +0000
Message-ID: <108046.rc558250681@nixpkgs.nixlore.dev>
In-Reply-To: <108046.rc558239297@nixpkgs.nixlore.dev>
References: <108046@nixpkgs.nixlore.dev> <108046.rc558239297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108046#discussion_r558250681
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openldap/default.nix b/pkgs/development/libraries/openldap/default.nix
> @@ -54,19 +56,20 @@ stdenv.mkDerivation rec {
> [...]
> -  # 1. Fixup broken libtool
> -  # 2. Libraries left in the build location confuse `patchelf --shrink-rpath`
> +  # 1. Libraries left in the build location confuse `patchelf --shrink-rpath`
>    #    Delete these to let patchelf discover the right path instead.
>    #    FIXME: that one can be removed when https://github.com/NixOS/patchelf/pull/98
>    #    is in Nixpkgs patchelf.
> +  # 2. Fixup broken libtool for openssl and cyrus_sasl respectly if they are not
> +  #    overridden to be null.

Fixed the comment and re added the openssl fix which I removed erroneously yesterday.
