From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ibus: 1.5.24 -> 1.5.26
Date: Mon, 14 Mar 2022 14:40:20 +0000
Message-ID: <164105.rc826022953@nixpkgs.nixlore.dev>
In-Reply-To: <164105.rc826011775@nixpkgs.nixlore.dev>
References: <164105@nixpkgs.nixlore.dev> <164105.rc826011775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164105#discussion_r826022953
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

Either way is fine, though if we keep it in a patch, it should probably go to a separate patch file. `fix-paths.patch` is usually refers to runtime paths in the code, rather than installation paths (yeah, the name is not good).
