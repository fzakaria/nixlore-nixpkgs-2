From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] remote-ssh: fix Node not patching automatically
Date: Sat, 19 Nov 2022 03:56:37 +0000
Message-ID: <192679.rc1027029542@nixpkgs.nixlore.dev>
In-Reply-To: <192679.rc1016460249@nixpkgs.nixlore.dev>
References: <192679@nixpkgs.nixlore.dev> <192679.rc1016460249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192679#discussion_r1027029542
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/remote-ssh/default.nix b/pkgs/applications/editors/vscode/extensions/remote-ssh/default.nix
> @@ -9,29 +9,68 @@
> [...]
> +    fi
> +
>      ${lib.optionalString useLocalExtensions ''
>        # Use local extensions
>        if [ -d $HOME/.vscode/extensions ]; then
> -        if ! test -L "$HOME/.vscode-server/extensions"; then
> +        if ! [ -L $HOME/.vscode-server/extensions ]; then
> +          if [ -e $HOME/.vscode-server/extensions ]; then

I've simplified the logic by removing the symbolic check on `~/.vscode-server/extensions` :+1:
