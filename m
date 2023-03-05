From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/10]_texlive.combine:_move_dependencies_to_attribu?= =?utf-8?q?te_tlDeps,_resolve_them_=E2=80=A6?=
Date: Sun, 05 Mar 2023 21:01:40 +0000
Message-ID: <218331.rc1125733828@nixpkgs.nixlore.dev>
In-Reply-To: <218331.rc1125702796@nixpkgs.nixlore.dev>
References: <218331@nixpkgs.nixlore.dev> <218331.rc1125702796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218331#discussion_r1125733828
X-GitHub-Login: xworld21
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

done this as well
