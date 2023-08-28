From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] texlive: split outputs & spring cleaning
Date: Mon, 28 Aug 2023 22:59:57 +0000
Message-ID: <252012.rc1308036189@nixpkgs.nixlore.dev>
In-Reply-To: <252012.rc1308001135@nixpkgs.nixlore.dev>
References: <252012@nixpkgs.nixlore.dev> <252012.rc1308001135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252012#discussion_r1308036189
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

Excellent, https://tug.org/texlive/doc/tlbuild.html#Cross-problems lists the binaries required for cross compiling:

> This approach would also be possible for the tools such as tangle used in the module texk/web2c to build the WEB programs, but that would require first building a native kpathsea library. To avoid this complication, cross compilation of programs written in (C)WEB requires sufficiently recent installed versions of tangle, ctangle, otangle, and tie.

Hence the outputs `core.web`, `core.cweb`, `core.omegaware`, `core.tie` should suffice, in theory. I don't have the means to test it though.
