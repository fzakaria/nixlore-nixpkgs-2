From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] misc/vscode-extensions: improve scripts for updating VSC extensions
Date: Thu, 04 Mar 2021 02:40:35 +0000
Message-ID: <113280.rc587004610@nixpkgs.nixlore.dev>
In-Reply-To: <113280.rc577214277@nixpkgs.nixlore.dev>
References: <113280@nixpkgs.nixlore.dev> <113280.rc577214277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113280#discussion_r587004610
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vscode-extensions/list_installed_exts.sh b/pkgs/misc/vscode-extensions/list_installed_exts.sh
> @@ -0,0 +1,17 @@
> [...]
> +
> +# See if we can find our `code` binary somewhere.
> +# If the user passed in positional parameters, assume that the first is the
> +# path to the code binary. Otherwise try 'code' and 'code-insiders'.
> +if [ $# -ne 0 ]; then
> +    CODE=$1
> +else
> +    CODE=$(command -v code || command -v code-insiders)

which and command shouldn't matter here because my dotfiles shouldn't pollute the update script.
