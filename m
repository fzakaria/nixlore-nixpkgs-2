From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] runLaTeX: fixed empty table of contents + refactor
Date: Wed, 18 Nov 2020 22:24:14 +0000
Message-ID: <104185.rc526463557@nixpkgs.nixlore.dev>
In-Reply-To: <104185.patch.cdf63f308d36@nixpkgs.nixlore.dev>
References: <104185@nixpkgs.nixlore.dev> <104185.patch.cdf63f308d36@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104185#discussion_r526463557
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/nix/run-latex.sh b/pkgs/tools/typesetting/tex/nix/run-latex.sh
> @@ -105,20 +104,14 @@ if test -f $rootNameBase.idx; then
> [...]
>  
>  
> -if test "$runNeeded"; then
> -    echo "PASS 3..."
> -    runLaTeX
> -    echo
> -fi
> +runLaTeX

Actually, should we not re-run this if pass is already equal or bigger than 2?
