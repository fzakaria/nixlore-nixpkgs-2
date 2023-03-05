From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/10]_texlive.combine:_move_dependencies_to_attribu?= =?utf-8?q?te_tlDeps,_resolve_them_=E2=80=A6?=
Date: Sun, 05 Mar 2023 17:16:15 +0000
Message-ID: <218331.rc1125702886@nixpkgs.nixlore.dev>
In-Reply-To: <218331.patch.35b698d0b219@nixpkgs.nixlore.dev>
References: <218331@nixpkgs.nixlore.dev> <218331.patch.35b698d0b219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218331#discussion_r1125702886
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/mftrace/default.nix b/pkgs/tools/typesetting/tex/mftrace/default.nix
> @@ -45,8 +45,8 @@ let self = stdenv.mkDerivation rec {
>    # experimental texlive.combine support
>    # (note that only the bin/ folder will be combined into texlive)
>    passthru.tlType = "bin";
> -  passthru.pkgs = [ self ] ++
> -    (with texlive; kpathsea.pkgs ++ t1utils.pkgs ++ metafont.pkgs);
> +  passthru.tlDeps = with texlive; [ kpathsea t1utils metafont ];
> +  passthru.pkgs = [ self ];

```suggestion
  passthru = {
    tlType = "bin";
    tlDeps = with texlive; [ kpathsea t1utils metafont ];
    pkgs = [ self ];
  };
```
