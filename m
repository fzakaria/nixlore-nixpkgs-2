From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/10]_texlive.combine:_move_dependencies_to_attribu?= =?utf-8?q?te_tlDeps,_resolve_them_=E2=80=A6?=
Date: Sun, 05 Mar 2023 20:59:31 +0000
Message-ID: <218331.rc1125733541@nixpkgs.nixlore.dev>
In-Reply-To: <218331.rc1125702886@nixpkgs.nixlore.dev>
References: <218331@nixpkgs.nixlore.dev> <218331.rc1125702886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218331#discussion_r1125733541
X-GitHub-Login: xworld21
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

Forgot to do this in my first forced push, I have updated this as well in all four packages.
