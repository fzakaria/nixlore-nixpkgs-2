From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ibus: 1.5.24 -> 1.5.26
Date: Mon, 14 Mar 2022 14:35:02 +0000
Message-ID: <164105.rc826017138@nixpkgs.nixlore.dev>
In-Reply-To: <164105.rc826011775@nixpkgs.nixlore.dev>
References: <164105@nixpkgs.nixlore.dev> <164105.rc826011775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164105#discussion_r826017138
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/ibus/fix-paths.patch b/pkgs/tools/inputmethods/ibus/fix-paths.patch
> @@ -1,6 +1,41 @@
> [...]
> + AM_CONDITIONAL([ENABLE_SYSTEMD], [test x"$enable_systemd" = x"yes"])
> + 
> + if test x"$enable_systemd" = x"yes"; then
> +-    PKG_CHECK_MODULES(SYSTEMD, [
> +-        systemd >= 0.7.5
> +-    ])
> +-    AC_SUBST([SYSTEMD_USER_UNIT_DIR], [`$PKG_CONFIG --variable systemduserunitdir systemd`])
> ++    AC_SUBST([SYSTEMD_USER_UNIT_DIR], [/lib/systemd/user])

Also there is an alternative of keeping systemd and overriding the path using environment variable:

https://github.com/NixOS/nixpkgs/blob/5838071b796962321636e4ec5fca7b48753b74ef/pkgs/tools/misc/colord/default.nix#L97
