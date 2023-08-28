From: "apfelkuchen6" <apfelkuchen6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] texlive: split outputs & spring cleaning
Date: Mon, 28 Aug 2023 19:28:08 +0000
Message-ID: <252012.rc1307819213@nixpkgs.nixlore.dev>
In-Reply-To: <252012.patch.e27c4d3aa29a@nixpkgs.nixlore.dev>
References: <252012@nixpkgs.nixlore.dev> <252012.patch.e27c4d3aa29a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252012#discussion_r1307819213
X-GitHub-Login: apfelkuchen6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/bin.nix b/pkgs/tools/typesetting/tex/texlive/bin.nix
> @@ -241,92 +245,73 @@ core-big = stdenv.mkDerivation { #TODO: upmendex
> [...]
>      "metafont"
>      "mflua"
>      "metapost"
>      "luatex"
>      "luahbtex"
> -    "luajittex"
> +    "ptex"
> +    "uptex"

there are currently overrides for ptex and uptex in tlpdb-overrides that make the bin containers look for some binaries in bin.metapost, but now the binaries are placed in bin.ptex / bin.uptex.

So the overrides can be removed:
https://github.com/NixOS/nixpkgs/blob/c372337790cee1194c0ee5430a90c4739eb39a5a/pkgs/tools/typesetting/tex/texlive/tlpdb-overrides.nix#L123-L149
