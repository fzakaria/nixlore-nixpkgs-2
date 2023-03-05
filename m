From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/10]_texlive.combine:_move_dependencies_to_attribu?= =?utf-8?q?te_tlDeps,_resolve_them_=E2=80=A6?=
Date: Sun, 05 Mar 2023 20:53:57 +0000
Message-ID: <218331.rc1125732796@nixpkgs.nixlore.dev>
In-Reply-To: <218331.rc1125553288@nixpkgs.nixlore.dev>
References: <218331@nixpkgs.nixlore.dev> <218331.rc1125553288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218331#discussion_r1125732796
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/combine.nix b/pkgs/tools/typesetting/tex/texlive/combine.nix
> @@ -35,16 +35,14 @@ let
> [...]
>    name = "texlive-${extraName}-${bin.texliveYear}${extraVersion}";
> 
>    extraPrefix = "/share/texmf";
> 
>    ignoreCollisions = false;
> -  paths = pkgList.nonbin;
> +  # remove irrelevant source of derivation changes by sorting
> +  paths = lib.sort (a: b: a.outPath < b.outPath) (pkgList.nonbin);

This is to avoid a recompile if dependencies appear in a different order, for instance if a user calls `texlive.combine` in a slightly different way. The output does not depend on the order, so avoiding a (slow) recompile is nice. I couldn't measure an effect on the evaluation time.
