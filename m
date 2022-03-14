From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ibus: 1.5.24 -> 1.5.26
Date: Mon, 14 Mar 2022 14:30:18 +0000
Message-ID: <164105.rc826011775@nixpkgs.nixlore.dev>
In-Reply-To: <164105.patch.44564fc39c8a@nixpkgs.nixlore.dev>
References: <164105@nixpkgs.nixlore.dev> <164105.patch.44564fc39c8a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164105#discussion_r826011775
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

Why not just use `${prefix}/lib/systemd/user` here, instead all the hoops above? (Thinking `${}` is the correct interpolation scheme in here, but not completely sure, maybe also try `$()`, and either of those with doubled `$`.)
