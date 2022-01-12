From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] texlive: 2021.20210408 -> 2021.20211227
Date: Wed, 12 Jan 2022 04:47:20 +0000
Message-ID: <154105.rc782705596@nixpkgs.nixlore.dev>
In-Reply-To: <154105.rc782485049@nixpkgs.nixlore.dev>
References: <154105@nixpkgs.nixlore.dev> <154105.rc782485049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154105#discussion_r782705596
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/combine.nix b/pkgs/tools/typesetting/tex/texlive/combine.nix
> @@ -223,17 +223,17 @@ in (buildEnv {
> [...]
>  
>      # Disable unavailable map files
>      echo y | perl `type -P updmap.pl` --sys --syncwithtrees --force
>      # Regenerate the map files (this is optional)
>      perl `type -P updmap.pl` --sys --force
>  
> -    perl `type -P mktexlsr.pl` ./share/texmf-* # to make sure
> +    perl `type -P mktexlsr.pl` --sort ./share/texmf-* # to make sure

Right, I think, several people, including you, had figured out this part, but it was never merged
