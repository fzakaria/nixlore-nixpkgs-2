From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] texlive: split outputs & spring cleaning
Date: Mon, 28 Aug 2023 21:58:57 +0000
Message-ID: <252012.rc1308001135@nixpkgs.nixlore.dev>
In-Reply-To: <252012.patch.e27c4d3aa29a@nixpkgs.nixlore.dev>
References: <252012@nixpkgs.nixlore.dev> <252012.patch.e27c4d3aa29a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252012#discussion_r1308001135
X-GitHub-Login: xworld21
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

I probably broke cross-compiling here, we need `texlive.bin.core.web` and maybe also `cweb`, `tie`, `ctie`... some of those.
