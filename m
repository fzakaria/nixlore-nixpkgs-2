From: "apfelkuchen6" <apfelkuchen6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] texdoc: install zsh completion
Date: Tue, 22 Aug 2023 12:55:37 +0000
Message-ID: <247323.rc1301605635@nixpkgs.nixlore.dev>
In-Reply-To: <247323.patch.65923600fec7@nixpkgs.nixlore.dev>
References: <247323@nixpkgs.nixlore.dev> <247323.patch.65923600fec7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247323#discussion_r1301605635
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

I can't get this to work.

It looks like this is more intended to be a snippet inside a shellrc instead of a standalone completion file. I [think](https://man.archlinux.org/man/zshcompsys.1.en#Autoloaded_files) the completion file should start with a magic comment `#compdef texdoc` and contain a script that is run whenever texdoc is completed -- So I tried executing the function `__texdoc` defined by the script:
```suggestion
          substituteInPlace "$TMPDIR"/_texdoc \
            --replace 'compdef __texdoc texdoc' '#compdef texdoc' \
            --replace '$(kpsewhich -var-value TEXMFROOT)/tlpkg/texlive.tlpdb' '$(kpsewhich Data.tlpdb.lua)' \
            --replace '/^name[^.]*$/ {print $2}' '/^  \["[^"]*"\] = {$/ { print substr($1,3,length($1)-4) }'
          echo __texdoc >> $TMPDIR/_texdoc
```

But this still doesn't work for me any I'm not really whether I'm just holding it terribly wrong.
