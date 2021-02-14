From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openldap: fix build if openssl or cyrus_sasl are overridden to null, add flag for cyrus_sasl, require openssl
Date: Sun, 14 Feb 2021 23:40:29 +0000
Message-ID: <108046.rc575883576@nixpkgs.nixlore.dev>
In-Reply-To: <108046.rc575882837@nixpkgs.nixlore.dev>
References: <108046@nixpkgs.nixlore.dev> <108046.rc575882837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108046#discussion_r575883576
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openldap/default.nix b/pkgs/development/libraries/openldap/default.nix
> @@ -54,19 +56,27 @@ stdenv.mkDerivation rec {
> [...]
>      rm -r contrib/slapd-modules/passwd/*/.libs
> +    for f in $out/lib/libldap.la $out/lib/libldap_r.la; do
> +<<<<<<< HEAD
> +  '' + stdenv.lib.optionalString (cyrus_sasl != null) ''
> +      substituteInPlace $f --replace '-lsasl2' '-L${cyrus_sasl.out}/lib -lsasl2'
> +  '' + stdenv.lib.optionalString (openssl != null) ''
> +=======
> +>>>>>>> 52df434b008 (openldap: add flag for cyrus_sasl, require openssl)

lol, fixed now.
