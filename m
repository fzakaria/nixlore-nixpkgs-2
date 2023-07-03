From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tmux: provide `tmux-256color` terminfo on macOS
Date: Mon, 03 Jul 2023 13:27:33 +0000
Message-ID: <241030.rc1250895759@nixpkgs.nixlore.dev>
In-Reply-To: <241030.patch.3ec619c81474@nixpkgs.nixlore.dev>
References: <241030@nixpkgs.nixlore.dev> <241030.patch.3ec619c81474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241030#discussion_r1250895759
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/tmux/default.nix b/pkgs/tools/misc/tmux/default.nix
> @@ -65,6 +65,14 @@ stdenv.mkDerivation rec {
> [...]
> +  '' + lib.optionalString stdenv.isDarwin ''
> +    mkdir -p $terminfo/share/terminfo/74 $out/nix-support
> +    cp -v ${ncurses}/share/terminfo/74/tmux $terminfo/share/terminfo/74
> +    # macOS ships an old version (5.7) of ncurses which does not include tmux-256color so we need to provide it from our ncurses.
> +    # However, due to a bug in ncurses 5.7, we need to first patch the terminfo before we can use it with macOS.
> +    # https://gpanders.com/blog/the-definitive-guide-to-using-tmux-256color-on-macos/
> +    tic -o $terminfo/share/terminfo -x <(TERMINFO_DIRS=${ncurses}/share/terminfo infocmp -x tmux-256color | sed 's|pairs#0x10000|pairs#32767|')
> +    echo "$terminfo" >> $out/nix-support/propagated-user-env-packages

We can move this to passthru, so we don't need to build tmux to get the terminfo.
