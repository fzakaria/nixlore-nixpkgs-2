From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vim_configurable: fix cross compile
Date: Sat, 18 Sep 2021 05:52:06 +0000
Message-ID: <138325.rc711507262@nixpkgs.nixlore.dev>
In-Reply-To: <138325.rc711398684@nixpkgs.nixlore.dev>
References: <138325@nixpkgs.nixlore.dev> <138325.rc711398684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138325#discussion_r711507262
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/configurable.nix b/pkgs/applications/editors/vim/configurable.nix
> @@ -93,6 +93,18 @@ in stdenv.mkDerivation rec {
> [...]
> +    "--with-tlib=ncurses"
> +    "vim_cv_terminfo=yes"
> +    "vim_cv_tgetent=zero" # it does on native anyway
> +    "vim_cv_tty_group=tty"
> +    "vim_cv_tty_mode=0660"
> +    "vim_cv_getcwd_broken=no"
> +    "vim_cv_stat_ignores_slash=yes"
> +    "ac_cv_sizeof_int=4"

yup removed this from `vim` and this PR, can confirm that cross compiles work without it.
