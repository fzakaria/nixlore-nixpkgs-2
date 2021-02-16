From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] misc/vscode-extensions: improve scripts for updating VSC extensions
Date: Tue, 16 Feb 2021 23:35:48 +0000
Message-ID: <113280.rc577214102@nixpkgs.nixlore.dev>
In-Reply-To: <113280.patch.c58e9d3590b9@nixpkgs.nixlore.dev>
References: <113280@nixpkgs.nixlore.dev> <113280.patch.c58e9d3590b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113280#discussion_r577214102
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vscode-extensions/update_exts.sh b/pkgs/misc/vscode-extensions/update_exts.sh
> @@ -0,0 +1,65 @@
> [...]
> +    exit 1
> +}
> +
> +# Helper to clean up after ourselves if we're killed by SIGINT.
> +function clean_up() {
> +    TDIR="${TMPDIR:-/tmp}"
> +    echo "Script killed, cleaning up tmpdirs: $TDIR/vscode_exts_*" >&2
> +    rm -Rf "$TDIR/vscode_exts_*"

```suggestion
    rm -rf "$TDIR/vscode_exts_*"
```
