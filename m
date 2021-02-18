From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openldap: fix build if openssl or cyrus_sasl are overridden to null, add flag for cyrus_sasl, require openssl
Date: Thu, 18 Feb 2021 23:15:24 +0000
Message-ID: <108046.rc578813743@nixpkgs.nixlore.dev>
In-Reply-To: <108046.rc578812222@nixpkgs.nixlore.dev>
References: <108046@nixpkgs.nixlore.dev> <108046.rc578812222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108046#discussion_r578813743
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openldap/default.nix b/pkgs/development/libraries/openldap/default.nix
> @@ -54,19 +56,21 @@ stdenv.mkDerivation rec {
> [...]
> -        -e 's,-lssl,-L${openssl.out}/lib -lssl,' \
> -        -i $out/lib/libldap.la -i $out/lib/libldap_r.la
> -
> -    rm -rf $out/var
> +    rm -r "$out/var"
>      rm -r libraries/*/.libs
>      rm -r contrib/slapd-modules/passwd/*/.libs
> +    for f in "$out/lib/libldap.la" "$out/lib/libldap_r.la"; do

Why _remove_ quoting? This is really bizarre bikeshedding.
