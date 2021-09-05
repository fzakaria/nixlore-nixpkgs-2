From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix ShellCheck warnings in /etc/bashrc
Date: Sun, 05 Sep 2021 02:11:06 +0000
Message-ID: <136727.rc702352314@nixpkgs.nixlore.dev>
In-Reply-To: <136727.rc702346737@nixpkgs.nixlore.dev>
References: <136727@nixpkgs.nixlore.dev> <136727.rc702346737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136727#discussion_r702352314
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

Makes sense.
