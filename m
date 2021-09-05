From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix ShellCheck warnings in /etc/bashrc
Date: Sun, 05 Sep 2021 01:38:24 +0000
Message-ID: <136727.rc702349763@nixpkgs.nixlore.dev>
In-Reply-To: <136727.rc702346737@nixpkgs.nixlore.dev>
References: <136727@nixpkgs.nixlore.dev> <136727.rc702346737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136727#discussion_r702349763
X-GitHub-Login: andersk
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

While `[ … -o … ]` is fundamentally unreliable due to a [grammatical ambiguity](https://rg1-teaching.mpi-inf.mpg.de/unixffb-ss98/quoting-guide.html#ssect:appl-test), I don’t have a preference between `[ … ] || [ … ]` and `[[ … || … ]]` except that the latter is non-portable (which isn’t a concern here), so I went with the one that’s more common.
