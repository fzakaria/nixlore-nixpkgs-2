From: "TyberiusPrime" <TyberiusPrime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kent: restore building version 404
Date: Wed, 21 Dec 2022 12:43:21 +0000
Message-ID: <206991.rc1054345363@nixpkgs.nixlore.dev>
In-Reply-To: <206991.rc1053348249@nixpkgs.nixlore.dev>
References: <206991@nixpkgs.nixlore.dev> <206991.rc1053348249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206991#discussion_r1054345363
X-GitHub-Login: TyberiusPrime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/kent/default.nix b/pkgs/applications/science/biology/kent/default.nix
> @@ -30,6 +30,11 @@ stdenv.mkDerivation rec {
>  
>      substituteInPlace ./src/hg/sqlEnvTest.sh \
>        --replace "which mysql_config" "${which}/bin/which ${libmysqlclient}/bin/mysql_config"
> +
> +    # https://github.com/ucscGenomeBrowser/kent/pull/54/commits
> +    substituteInPlace ./src/inc/htmshell.h \
> +      --replace "jmp_buf htmlRecover" "extern jmp_buf htmlRecover"

As requested.
