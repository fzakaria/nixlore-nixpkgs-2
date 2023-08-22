From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] texdoc: install zsh completion
Date: Tue, 22 Aug 2023 15:05:48 +0000
Message-ID: <247323.rc1301794525@nixpkgs.nixlore.dev>
In-Reply-To: <247323.rc1301605635@nixpkgs.nixlore.dev>
References: <247323@nixpkgs.nixlore.dev> <247323.rc1301605635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247323#discussion_r1301794525
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/default.nix b/pkgs/tools/typesetting/tex/texlive/default.nix
> @@ -405,6 +407,16 @@ let
> [...]
> +
> +        # install zsh completion
> +        postFixup = ''
> +          TEXMFCNF="${bin.core}"/share/texmf-dist/web2c TEXMF="$scriptsFolder/../.." \
> +            texlua "$out"/bin/texdoc --print-completion zsh > "$TMPDIR"/_texdoc
> +          substituteInPlace "$TMPDIR"/_texdoc \
> +            --replace '$(kpsewhich -var-value TEXMFROOT)/tlpkg/texlive.tlpdb' '$(kpsewhich Data.tlpdb.lua)' \
> +            --replace '/^name[^.]*$/ {print $2}' '/^  \["[^"]*"\] = {$/ { print substr($1,3,length($1)-4) }'

Rebased, it should work now. Just copy `_texdoc` in one of your `$fpath`, run `compinit -u` if not already in your `.zshrc`, and you should get completions.
