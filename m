From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] texlive: generate fmtutil.cnf
Date: Sat, 17 Jul 2021 11:42:41 +0000
Message-ID: <130041.rc671686873@nixpkgs.nixlore.dev>
In-Reply-To: <130041.patch.5fc3462a467f@nixpkgs.nixlore.dev>
References: <130041@nixpkgs.nixlore.dev> <130041.patch.5fc3462a467f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130041#discussion_r671686873
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/combine.nix b/pkgs/tools/typesetting/tex/texlive/combine.nix
> @@ -212,7 +224,7 @@ in (buildEnv {
>  
>      perl `type -P mktexlsr.pl` ./share/texmf
>      ${bin.texlinks} "$out/bin" && wrapBin
> -    (perl `type -P fmtutil.pl` --sys --all || true) | grep '^fmtutil' # too verbose
> +    perl `type -P fmtutil.pl` --sys --all | grep '^fmtutil' # too verbose

Little known fact: `set -e` doesn't catch things like `false | cat`
