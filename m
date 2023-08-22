From: "apfelkuchen6" <apfelkuchen6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] texdoc: install zsh completion
Date: Tue, 22 Aug 2023 16:16:03 +0000
Message-ID: <247323.rc1301885734@nixpkgs.nixlore.dev>
In-Reply-To: <247323.rc1301605635@nixpkgs.nixlore.dev>
References: <247323@nixpkgs.nixlore.dev> <247323.rc1301605635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247323#discussion_r1301885734
X-GitHub-Login: apfelkuchen6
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

hm, I'm reasonably sure that's what I've done. It works now after removing out most of my zshrc, deleting my zcompdump and rebooting for good measure. *scratches head*.

Anyway, texdoc works now :)
