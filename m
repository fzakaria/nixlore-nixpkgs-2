From: "eliasp" <eliasp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] realmd: init at 0.17.0
Date: Fri, 09 Jul 2021 22:57:43 +0000
Message-ID: <128464.rc667246562@nixpkgs.nixlore.dev>
In-Reply-To: <128464.rc661041431@nixpkgs.nixlore.dev>
References: <128464@nixpkgs.nixlore.dev> <128464.rc661041431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128464#discussion_r667246562
X-GitHub-Login: eliasp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/realmd/default.nix b/pkgs/os-specific/linux/realmd/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +    libkrb5
> +    libtool
> +    libxslt
> +    openldap
> +    pkg-config
> +    polkit
> +    systemd
> +    xmlto

Without `pkg-config` in `buildInputs`, it fails:
```
checking for XML::Parser... ok
checking for pkg-config... no
checking for locale.h... yes
checking for LC_MESSAGES... yes
checking for CFPreferencesCopyAppValue... no
checking for CFLocaleCopyCurrent... no
checking for libintl.h... yes
checking for ngettext in libc... yes
checking for dgettext in libc... yes
checking for bind_textdomain_codeset... yes
checking for msgfmt... (cached) /nix/store/mnfr685721nrrv1wb8pilbdnl2d57gm5-gettext-0.21/bin/msgfmt
checking for dcgettext... yes
checking if msgfmt accepts -c... yes
checking for gmsgfmt... (cached) /nix/store/mnfr685721nrrv1wb8pilbdnl2d57gm5-gettext-0.21/bin/msgfmt
checking for xgettext... (cached) /nix/store/mnfr685721nrrv1wb8pilbdnl2d57gm5-gettext-0.21/bin/xgettext
./configure: line 7662: syntax error near unexpected token `GLIB,'
./configure: line 7662: `PKG_CHECK_MODULES(GLIB,'
builder for '/nix/store/1fjdp5bckxc81x8s0vsynmrjb8p453n2-realmd-0.17.0.drv' failed with exit code 2
```

Applied your suggestion + re-added `pkg-config`.
