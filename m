From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openldap: fix build if openssl or cyrus_sasl are overridden to null, add flag for cyrus_sasl, require openssl
Date: Thu, 18 Feb 2021 23:11:35 +0000
Message-ID: <108046.rc578812177@nixpkgs.nixlore.dev>
In-Reply-To: <108046.patch.11db7a7f6db7@nixpkgs.nixlore.dev>
References: <108046@nixpkgs.nixlore.dev> <108046.patch.11db7a7f6db7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108046#discussion_r578812177
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openldap/default.nix b/pkgs/development/libraries/openldap/default.nix
> @@ -54,19 +56,21 @@ stdenv.mkDerivation rec {
> [...]
> +  # 2. Fixup broken libtool for openssl and cyrus_sasl (if it is not disabled)
>    preFixup = ''
> -    sed -e 's,-lsasl2,-L${cyrus_sasl.out}/lib -lsasl2,' \
> -        -e 's,-lssl,-L${openssl.out}/lib -lssl,' \
> -        -i $out/lib/libldap.la -i $out/lib/libldap_r.la
> -
> -    rm -rf $out/var
> +    rm -r "$out/var"

```suggestion
    rm -r $out/var
```
