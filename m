From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/10]_texlive.combine:_move_dependencies_to_attribu?= =?utf-8?q?te_tlDeps,_resolve_them_=E2=80=A6?=
Date: Sat, 04 Mar 2023 20:53:40 +0000
Message-ID: <218331.rc1125552849@nixpkgs.nixlore.dev>
In-Reply-To: <218331.rc1125510984@nixpkgs.nixlore.dev>
References: <218331@nixpkgs.nixlore.dev> <218331.rc1125510984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218331#discussion_r1125552849
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/auto-multiple-choice/default.nix b/pkgs/applications/misc/auto-multiple-choice/default.nix
> @@ -23,14 +23,16 @@
>  , poppler
>  , auto-multiple-choice
>  }:
> -stdenv.mkDerivation rec {
> +lib.fix (self: stdenv.mkDerivation rec {

And it should handle package overrides!
