From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-option: init at 1.0
Date: Sun, 31 Oct 2021 15:23:11 +0000
Message-ID: <143999.rc739838138@nixpkgs.nixlore.dev>
In-Reply-To: <143999@nixpkgs.nixlore.dev>
References: <143999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143999#discussion_r739838138
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/nix/options/options b/pkgs/tools/nix/options/options
> @@ -0,0 +1,81 @@
> [...]
> +            IFS='#' read -a FLAKE_PARTS <<< "$1"
> +            shift
> +            echo "$FLAKE_PARTS"
> +            if [[ "${FLAKE_PARTS[0]}" =~ ^[./] ]]; then
> +                DIR=`cd "${FLAKE_PARTS[0]}"; pwd`
> +                echo "(import flake-compat {src = \"$DIR\";}).defaultNix.${FLAKE_PARTS[1]}" >> $TEMPFILE
> +            else
> +                echo "(import flake-compat {src = \"${FLAKE_PARTS[0]}\";}).defaultNix.${FLAKE_PARTS[1]}" >> $TEMPFILE

```suggestion
                echo "(import flake-compat {src = \"${FLAKE_PARTS[0]}\";}).defaultNix.${FLAKE_PARTS[1]}" >> "$TEMPFILE"
```
