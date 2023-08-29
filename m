From: "apfelkuchen6" <apfelkuchen6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] texlive: split outputs & spring cleaning
Date: Tue, 29 Aug 2023 13:16:44 +0000
Message-ID: <252012.rc1308804530@nixpkgs.nixlore.dev>
In-Reply-To: <252012.rc1308001135@nixpkgs.nixlore.dev>
References: <252012@nixpkgs.nixlore.dev> <252012.rc1308001135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252012#discussion_r1308804530
X-GitHub-Login: apfelkuchen6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/bin.nix b/pkgs/tools/typesetting/tex/texlive/bin.nix
> @@ -76,17 +97,28 @@ let
> [...]
> +    "kpathsea" "lacheck" "lcdftypetools" "m_tx" "makeindex" "mfware" "musixtnt"
> +    "omegaware" "patgen" "pdftex" "pdftosrc" "pmx" "ps2eps" "ps2pk" "psutils"
> +    "ptex" "seetexk" "synctex" "t1utils" "tex" "tex4ht" "texlive_scripts_extra"
> +    "texware" "tie" "tpic2pdftex" "ttfutils" "uptex" "velthuis" "vlna" "web"
> +    "xml2pmx" ];
>  
>    nativeBuildInputs = [
>      pkg-config

I verified that it builds with `  nativeBuildInputs = [ pkg-config ] ++ lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) ( with texlive.bin.core; [ web cweb tie omegaware dev ] );`, but with no proper subset of those.
