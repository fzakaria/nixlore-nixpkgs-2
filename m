From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openldap: fix build if openssl or cyrus_sasl are overridden to null, add flag for cyrus_sasl, require openssl
Date: Thu, 31 Dec 2020 14:58:33 +0000
Message-ID: <108046.rc550499706@nixpkgs.nixlore.dev>
In-Reply-To: <108046.rc550494426@nixpkgs.nixlore.dev>
References: <108046@nixpkgs.nixlore.dev> <108046.rc550494426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108046#discussion_r550499706
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openldap/default.nix b/pkgs/development/libraries/openldap/default.nix
> @@ -54,20 +54,25 @@ stdenv.mkDerivation rec {
> [...]
> +    sed \
> +  '' + stdenv.lib.optionalString (cyrus_sasl != null) ''
> +        -e 's,-lsasl2,-L${cyrus_sasl.out}/lib -lsasl2,' \
> +  '' + stdenv.lib.optionalString (openssl != null) ''
> +        -e 's,-lssl,-L${openssl.out}/lib -lssl,' \
> +  '' + ''
> +        -i $out/lib/libldap.la -i $out/lib/libldap_r.la
> +  '');

fair enough, pushed a version that should be a bit better in that regard.
