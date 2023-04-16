From: "apfelkuchen6" <apfelkuchen6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive: build full TEXMFROOT for non-relocated packages
Date: Sun, 16 Apr 2023 22:46:29 +0000
Message-ID: <226536.rc1168044558@nixpkgs.nixlore.dev>
In-Reply-To: <226536.patch.ed56c9a4e3f0@nixpkgs.nixlore.dev>
References: <226536@nixpkgs.nixlore.dev> <226536.patch.ed56c9a4e3f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226536#discussion_r1168044558
X-GitHub-Login: apfelkuchen6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/combine.nix b/pkgs/tools/typesetting/tex/texlive/combine.nix
> @@ -99,7 +103,10 @@ in (buildEnv {
>      mkdir -p "$TEXMFCNF"
>      if [ -e "$TEXMFDIST/web2c/texmfcnf.lua" ]; then
>        sed \
> +        -e "s,\(TEXMFOS[ ]*=[ ]*\)[^\,]*,\1\"$TEXMFROOT\",g" \

What is the reason of the square brackets around the space? Do they do anything?
