From: "lambdadog" <lambdadog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pleroma: `pleroma_ctl instance gen` fails due to missing COOKIE file
Date: Thu, 28 Apr 2022 19:26:58 +0000
Message-ID: <170805.c1112577261@nixpkgs.nixlore.dev>
In-Reply-To: <170805@nixpkgs.nixlore.dev>
References: <170805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170805#issuecomment-1112577261
X-GitHub-Login: lambdadog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Somewhat unrelated, but https://github.com/NixOS/nixpkgs/blob/4ee88025c2e84139b42d44e9e1c1746c0e0e538d/pkgs/servers/pleroma/default.nix#L22-L25 is false.

You just have to use `wrapProgram`'s `--run` flag rather than `--set`. You can run arbitrary commands, including setting an environmental variable with `export`.

ex. (from a since deprecated hack I wrote to load my emacs config from nix)
```bash
  makeWrapper "$prog" "$out/bin/$progname" \
    --run 'test -a "$HOME/.emacs" && echo "~/.emacs exists, failing to load config." && exit 1' \
    --run 'test -d "$HOME/.emacs.d" && echo "~/.emacs.d exists, failing to load config." && exit 1' \
    --run 'export NIX_STORED_XDG_CONFIG_HOME=$XDG_CONFIG_HOME' \
    --run 'export EMACSNATIVELOADPATH="$EMACSNATIVELOADPATH:$HOME/.local/share/emacs/eln-cache/"' \
    --set XDG_CONFIG_HOME '${xdg-config-home}' \
    --set NIX_EMACS_INIT_PACKAGE '${configPkg.pname}'
```
