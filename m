From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/10]_texlive.combine:_move_dependencies_to_attribu?= =?utf-8?q?te_tlDeps,_resolve_them_=E2=80=A6?=
Date: Tue, 07 Mar 2023 01:07:29 +0000
Message-ID: <218331.rc1127231454@nixpkgs.nixlore.dev>
In-Reply-To: <218331.patch.a66723d4bf4f@nixpkgs.nixlore.dev>
References: <218331@nixpkgs.nixlore.dev> <218331.patch.a66723d4bf4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218331#discussion_r1127231454
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/auto-multiple-choice/default.nix b/pkgs/applications/misc/auto-multiple-choice/default.nix
> @@ -137,6 +136,11 @@ stdenv.mkDerivation rec {
>      XMLWriter
>    ]);
>  
> +  passthru = {
> +    tlType = "run";
> +    pkgs = [ finalAttrs.finalPackage ];

If this is the new standard, would you mind updating the docs:
https://github.com/NixOS/nixpkgs/blob/2dfe04b2d2373d552d782ac677b9348fd3bf66e4/doc/languages-frameworks/texlive.section.md?plain=1#L53
