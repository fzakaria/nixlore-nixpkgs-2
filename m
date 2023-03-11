From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/10]_texlive.combine:_move_dependencies_to_attribu?= =?utf-8?q?te_tlDeps,_resolve_them_=E2=80=A6?=
Date: Sat, 11 Mar 2023 21:04:12 +0000
Message-ID: <218331.rc1133147674@nixpkgs.nixlore.dev>
In-Reply-To: <218331.patch.4319e1ceb24d@nixpkgs.nixlore.dev>
References: <218331@nixpkgs.nixlore.dev> <218331.patch.4319e1ceb24d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218331#discussion_r1133147674
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/literate-programming/noweb/default.nix b/pkgs/development/tools/literate-programming/noweb/default.nix
> @@ -70,8 +70,10 @@ lib.fix (noweb: stdenv.mkDerivation rec {
> [...]
>    outputs = [ "out" "tex" ];
>  
> -  tlType = "run";
> -  passthru.pkgs = [ noweb.tex ];
> +  passthru = {
> +    tlType = "run";
> +    pkgs = [ finalAttrs.finalPackage.tex ];
> +  };

Tagging @yurrriq as I am also editing `noweb`.
