From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/10]_texlive.combine:_move_dependencies_to_attribu?= =?utf-8?q?te_tlDeps,_resolve_them_=E2=80=A6?=
Date: Sun, 05 Mar 2023 17:15:44 +0000
Message-ID: <218331.rc1125702796@nixpkgs.nixlore.dev>
In-Reply-To: <218331.patch.2020863f242e@nixpkgs.nixlore.dev>
References: <218331@nixpkgs.nixlore.dev> <218331.patch.2020863f242e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218331#discussion_r1125702796
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/sagetex/default.nix b/pkgs/misc/sagetex/default.nix
> @@ -4,10 +4,11 @@
> [...]
>  }:
>  
> -stdenv.mkDerivation rec {
> +lib.fix (self: stdenv.mkDerivation rec {
>    pname = "sagetex";
>    version = "3.6.1";
>    passthru.tlType = "run";
> +  passthru.pkgs = [ self ];

same and passthru is usually placed before meta
