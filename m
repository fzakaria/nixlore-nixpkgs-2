From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/10]_texlive.combine:_move_dependencies_to_attribu?= =?utf-8?q?te_tlDeps,_resolve_them_=E2=80=A6?=
Date: Sun, 05 Mar 2023 17:14:56 +0000
Message-ID: <218331.rc1125702688@nixpkgs.nixlore.dev>
In-Reply-To: <218331.patch.acb02e2fab3b@nixpkgs.nixlore.dev>
References: <218331@nixpkgs.nixlore.dev> <218331.patch.acb02e2fab3b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218331#discussion_r1125702688
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/eukleides/default.nix b/pkgs/applications/science/math/eukleides/default.nix
> @@ -50,9 +50,9 @@ lib.fix (eukleides: stdenv.mkDerivation rec {
> [...]
>  
>    passthru.tlType = "run";
> -  passthru.pkgs = [ eukleides.tex ]
> -    # packages needed by euktoeps, euktopdf and eukleides.sty
> -    ++ (with texlive; collection-pstricks.pkgs ++ epstopdf.pkgs ++ iftex.pkgs ++ moreverb.pkgs);
> +  # packages needed by euktoeps, euktopdf and eukleides.sty
> +  passthru.tlDeps = with texlive; [ collection-pstricks epstopdf iftex moreverb ];
> +  passthru.pkgs = [ eukleides.tex ];

```suggestion
  passthru = {
    tlDeps = with texlive; [ collection-pstricks epstopdf iftex moreverb ];
    pkgs = [ eukleides.tex ];
  };
```
