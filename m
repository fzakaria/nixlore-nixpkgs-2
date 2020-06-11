From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mariadb: don't move pam files on Darwin
Date: Thu, 11 Jun 2020 18:35:40 +0000
Message-ID: <90139.rc438992316@nixpkgs.nixlore.dev>
In-Reply-To: <90139.rc438949108@nixpkgs.nixlore.dev>
References: <90139@nixpkgs.nixlore.dev> <90139.rc438949108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90139#discussion_r438992316
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/mariadb/default.nix b/pkgs/servers/sql/mariadb/default.nix
> @@ -201,12 +201,12 @@ server = stdenv.mkDerivation (common // {
> [...]
> -    mv "$out"/OFF/suite/plugins/pam/mariadb_mtr "$out"/share/pam/etc/security
> -    rm -r "$out"/OFF
>    '' + optionalString withStorageMroonga ''
>      mv "$out"/share/{groonga,groonga-normalizer-mysql} "$out"/share/doc/mysql
>    '' + optionalString (!stdenv.hostPlatform.isDarwin) ''
> +    mv "$out"/OFF/suite/plugins/pam/pam_mariadb_mtr.so "$out"/share/pam/lib/security
> +    mv "$out"/OFF/suite/plugins/pam/mariadb_mtr "$out"/share/pam/etc/security
> +    rm -r "$out"/OFF

OK, ofborg seems to fail to build Darwin PRs so thanks :+1:.
