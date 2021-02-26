From: "cideM" <cideM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] misc/vscode-extensions: improve scripts for updating VSC extensions
Date: Fri, 26 Feb 2021 20:55:10 +0000
Message-ID: <113280.rc583912590@nixpkgs.nixlore.dev>
In-Reply-To: <113280.rc577214277@nixpkgs.nixlore.dev>
References: <113280@nixpkgs.nixlore.dev> <113280.rc577214277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113280#discussion_r583912590
X-GitHub-Login: cideM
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

Oh wow sorry I somehow read "switch" instead of "which" so my reply didn't make any sense.

I just kept 90% of the code from the way it was before and there just used `command` without giving it too much thought to be honest
