From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix ShellCheck warnings in /etc/bashrc
Date: Sun, 05 Sep 2021 01:00:00 +0000
Message-ID: <136727.rc702346737@nixpkgs.nixlore.dev>
In-Reply-To: <136727.patch.3d22ff149f25@nixpkgs.nixlore.dev>
References: <136727@nixpkgs.nixlore.dev> <136727.patch.3d22ff149f25@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136727#discussion_r702346737
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/bash/bash.nix b/nixos/modules/programs/bash/bash.nix
> @@ -78,10 +78,10 @@ in
>        promptInit = mkOption {
>          default = ''
>            # Provide a nice prompt if the terminal supports it.
> -          if [ "$TERM" != "dumb" -o -n "$INSIDE_EMACS" ]; then
> +          if [ "$TERM" != "dumb" ] || [ -n "$INSIDE_EMACS" ]; then

Do you think it's too different to switch from `[ .. -o .. ]` to `[[ .. || .. ]]` ?
