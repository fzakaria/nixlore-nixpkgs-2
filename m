From: "apfelkuchen6" <apfelkuchen6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] texlive: generate bin containers from tlpdb
Date: Wed, 12 Jul 2023 21:56:08 +0000
Message-ID: <225503.rc1261762831@nixpkgs.nixlore.dev>
In-Reply-To: <225503.patch.07e50252e16a@nixpkgs.nixlore.dev>
References: <225503@nixpkgs.nixlore.dev> <225503.patch.07e50252e16a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225503#discussion_r1261762831
X-GitHub-Login: apfelkuchen6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/combine.nix b/pkgs/tools/typesetting/tex/texlive/combine.nix
> @@ -199,54 +216,11 @@ in (buildEnv {
> [...]
> -      echo -n "Wrapping '$link'"
> -      rm "$link"
> -      makeWrapper "$target" "$link" \
> -        --prefix PATH : "${gnused}/bin:${gnugrep}/bin:${coreutils}/bin:$out/bin:${perl}/bin" \
> -        --set-default TEXMFCNF "$TEXMFCNF" \
> -        --set-default FONTCONFIG_FILE "${
> -          # neccessary for XeTeX to find the fonts distributed with texlive
> -          makeFontsConf { fontDirectories = [ "${texmfroot}/texmf-dist/fonts" ]; }

This was probably lost accidentally when rebasing. It is still neccessary.
