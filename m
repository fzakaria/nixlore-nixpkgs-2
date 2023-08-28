From: "apfelkuchen6" <apfelkuchen6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] texlive: split outputs & spring cleaning
Date: Mon, 28 Aug 2023 19:18:59 +0000
Message-ID: <252012.rc1307811232@nixpkgs.nixlore.dev>
In-Reply-To: <252012.patch.e27c4d3aa29a@nixpkgs.nixlore.dev>
References: <252012@nixpkgs.nixlore.dev> <252012.patch.e27c4d3aa29a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252012#discussion_r1307811232
X-GitHub-Login: apfelkuchen6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/bin.nix b/pkgs/tools/typesetting/tex/texlive/bin.nix
> @@ -144,46 +176,16 @@ core = stdenv.mkDerivation rec {
>      /* links format -> engine will be regenerated in texlive.combine
>         note: for unlinking, the texlinks patch is irrelevant, so we use
>         the included texlinks.sh to avoid the dependency on bin.texlinks */ ''
> -    PATH="$out/bin:$PATH" sh ../texk/texlive/linked_scripts/texlive-extra/texlinks.sh --cnffile "$out/share/texmf-dist/web2c/fmtutil.cnf" --unlink "$out/bin"
> -  '' + /* a few texmf-dist files are useful; take the rest from pkgs */ ''
> -    mv "$out/share/texmf-dist/web2c/texmf.cnf" .

the new texdoc zsh completion stuff makes use of this :-(
