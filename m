From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] infracost: init at 0.7.20
Date: Fri, 26 Feb 2021 19:42:23 +0000
Message-ID: <114402.rc583875891@nixpkgs.nixlore.dev>
In-Reply-To: <114402.patch.741e41ce898c@nixpkgs.nixlore.dev>
References: <114402@nixpkgs.nixlore.dev> <114402.patch.741e41ce898c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114402#discussion_r583875891
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/urfave-cli-completion/default.nix b/pkgs/development/libraries/urfave-cli-completion/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +      VER="$1"; NAME="$2"; OUT="$3"
> +      DIR="$( cd "$( dirname "''${BASH_SOURCE[0]}" )" >/dev/null 2>&1 && pwd )"
> +      mkdir -p $OUT/share/bash-completion/completions $OUT/share/zsh/site-functions
> +      # Our typical $NAME.bash format wouldn't work with the script
> +      ln -s "$DIR/$VER/bash_autocomplete" \
> +            "$out/share/bash-completion/completions/$NAME"
> +      ln -s "$DIR/$VER/zsh_autocomplete" \
> +            "$out/share/zsh/site-functions/_$NAME"

```suggestion
      ln -s "$DIR/$VER/bash_autocomplete" "$out/share/bash-completion/completions/$NAME"
      ln -s "$DIR/$VER/zsh_autocomplete" "$out/share/zsh/site-functions/_$NAME"
```
