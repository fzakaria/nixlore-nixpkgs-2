From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] postgresql: Remove dev dependencies from closure
Date: Sat, 09 Dec 2023 16:22:03 +0000
Message-ID: <179962.rc1421441886@nixpkgs.nixlore.dev>
In-Reply-To: <179962.patch.cc2469cd2baf@nixpkgs.nixlore.dev>
References: <179962@nixpkgs.nixlore.dev> <179962.patch.cc2469cd2baf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179962#discussion_r1421441886
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/patches/remove-refs-from-configure-flags.patch b/pkgs/servers/sql/postgresql/patches/remove-refs-from-configure-flags.patch
> @@ -0,0 +1,38 @@
> [...]
> +--- a/configure.ac
> ++++ b/configure.ac
> +@@ -27,7 +27,7 @@ AC_COPYRIGHT([Copyright (c) 1996-2022, PostgreSQL Global Development Group])
> + AC_CONFIG_SRCDIR([src/backend/access/common/heaptuple.c])
> + AC_CONFIG_AUX_DIR(config)
> + AC_PREFIX_DEFAULT(/usr/local/pgsql)
> +-AC_DEFINE_UNQUOTED(CONFIGURE_ARGS, ["$ac_configure_args"], [Saved arguments from configure])
> ++AC_DEFINE_UNQUOTED(CONFIGURE_ARGS, ["`echo "$ac_configure_args" | sed -E 's~/nix/store/.{32}-~/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-~g'`"], [Saved arguments from configure])

What's happening to e.g. tzdata which is also part of the configure flags and a store path? This means that every single reference in `configureFlags` silently gets discarded, correct?
