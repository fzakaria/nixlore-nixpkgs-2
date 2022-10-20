From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive: create reproducible .fmt files
Date: Thu, 20 Oct 2022 02:45:52 +0000
Message-ID: <196435.rc1000091355@nixpkgs.nixlore.dev>
In-Reply-To: <196435.patch.a41ae443f61d@nixpkgs.nixlore.dev>
References: <196435@nixpkgs.nixlore.dev> <196435.patch.a41ae443f61d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196435#discussion_r1000091355
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/combine.nix b/pkgs/tools/typesetting/tex/texlive/combine.nix
> @@ -228,6 +228,21 @@ in (buildEnv {
> [...]
> +      cd share/texmf-var/web2c/tex
> +      faketime $(date --utc -d@$SOURCE_DATE_EPOCH --iso-8601=seconds) tex -ini -jobname=tex -progname=tex tex.ini
> +      cd -
> +    fi
> +    if [[ -d share/texmf-var/web2c/luahbtex ]]
> +    then
> +      cd share/texmf-var/web2c/luahbtex
> +      faketime $(date --utc -d@$SOURCE_DATE_EPOCH --iso-8601=seconds) luahbtex -ini -jobname=lualatex -progname=lualatex lualatex.ini

Your link does not mention luahbtex, and the engines are supposed to be completely different. I assume you found an additional issue with it?
