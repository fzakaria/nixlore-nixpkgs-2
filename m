From: "apfelkuchen6" <apfelkuchen6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] texlive: unpack and expose useful tlpkg/ content; run postaction scripts
Date: Sun, 23 Apr 2023 14:25:49 +0000
Message-ID: <227803.rc1174591043@nixpkgs.nixlore.dev>
In-Reply-To: <227803.patch.1623309ee2df@nixpkgs.nixlore.dev>
References: <227803@nixpkgs.nixlore.dev> <227803.patch.1623309ee2df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227803#discussion_r1174591043
X-GitHub-Login: apfelkuchen6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/combine.nix b/pkgs/tools/typesetting/tex/texlive/combine.nix
> @@ -35,11 +37,8 @@ let
> [...]
>  
> -  texmfroot = (buildEnv {
> -    name = "${name}-texmfroot";
> -
> -    # the 'non-relocated' packages must live in $TEXMFROOT/texmf-dist (e.g. fmtutil, updmap look for perl modules there)
> -    extraPrefix = "/texmf-dist";
> +  texmfdist = (buildEnv {
> +    name = "${name}-texmfdist";

just to make sure: Is the reversal of #226536 intentional?
