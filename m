From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prismlauncher: bubblewrap and disable gamemodeSupport by default
Date: Sun, 11 Jun 2023 22:15:23 +0000
Message-ID: <236655.rc1225942462@nixpkgs.nixlore.dev>
In-Reply-To: <236655.rc1225920238@nixpkgs.nixlore.dev>
References: <236655@nixpkgs.nixlore.dev> <236655.rc1225920238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236655#discussion_r1225942462
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/prismlauncher/wrapper.nix b/pkgs/games/prismlauncher/wrapper.nix
> @@ -40,10 +46,66 @@ symlinkJoin {
> [...]
> +    ''--ro-bind-try "$XDG_RUNTIME_DIR/pulse" /tmp/pulse''
> +    ''--ro-bind-try "$XDG_RUNTIME_DIR/pipewire-0" /tmp/pipewire-0''
> +
> +    # Runtime args from `wrapperPreExec`.
> +    ''"''${args[@]}"''
> +
> +    # Data storage.
> +    ''--bind "''${XDG_DATA_HOME:+$HOME/.local/share}/PrismLauncher" $HOME/.local/share/PrismLauncher''

Oops, fixed now. Bash is so hard.
