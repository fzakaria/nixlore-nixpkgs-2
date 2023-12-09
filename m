From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] postgresql: Remove dev dependencies from closure
Date: Sat, 09 Dec 2023 19:26:26 +0000
Message-ID: <179962.rc1421559751@nixpkgs.nixlore.dev>
In-Reply-To: <179962.rc1421440962@nixpkgs.nixlore.dev>
References: <179962@nixpkgs.nixlore.dev> <179962.rc1421440962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179962#discussion_r1421559751
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/patches/prevent-output-cycle.patch b/pkgs/servers/sql/postgresql/patches/prevent-output-cycle.patch
> @@ -0,0 +1,17 @@
> [...]
> +@@ -152,9 +152,9 @@ pg_config_paths.h: $(top_builddir)/src/Makefile.global
> + 	echo "#define PGBINDIR \"$(bindir)\"" >$@
> + 	echo "#define PGSHAREDIR \"$(datadir)\"" >>$@
> + 	echo "#define SYSCONFDIR \"$(sysconfdir)\"" >>$@
> +-	echo "#define INCLUDEDIR \"$(includedir)\"" >>$@
> +-	echo "#define PKGINCLUDEDIR \"$(pkgincludedir)\"" >>$@
> +-	echo "#define INCLUDEDIRSERVER \"$(includedir_server)\"" >>$@
> ++	echo "#define INCLUDEDIR \"/dev/null/include\"" >>$@

It will return the wrong value but the assumption is that nothing uses the function for anything other than printing it in some build information pages.
