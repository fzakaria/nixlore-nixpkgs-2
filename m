From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/10]_texlive.combine:_move_dependencies_to_attribu?= =?utf-8?q?te_tlDeps,_resolve_them_=E2=80=A6?=
Date: Sat, 11 Mar 2023 21:25:30 +0000
Message-ID: <218331.rc1133149743@nixpkgs.nixlore.dev>
In-Reply-To: <218331.rc1125702638@nixpkgs.nixlore.dev>
References: <218331@nixpkgs.nixlore.dev> <218331.rc1125702638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218331#discussion_r1133149743
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/auto-multiple-choice/default.nix b/pkgs/applications/misc/auto-multiple-choice/default.nix
> @@ -23,14 +23,16 @@
> [...]
>    src = fetchurl {
>      url = "https://download.auto-multiple-choice.net/${pname}_${version}_precomp.tar.gz";
>      sha256 = "sha256-AjonJOooSe53Fww3QU6Dft95ojNqWrTuPul3nkIbctM=";
>    };
> -  tlType = "run";
> +
> +  passthru.tlType = "run";
> +  passthru.pkgs = [ self ];

(Indeed, 'infinite recursion ecountered' after a quick try. Also, `pkgs` and `tlType` are not used in the builder environment, so passthru makes sense for this. Marking as resolved.)
