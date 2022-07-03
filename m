From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] postgresql: Remove dev dependencies from closure
Date: Sun, 03 Jul 2022 01:22:35 +0000
Message-ID: <179962.rc912416989@nixpkgs.nixlore.dev>
In-Reply-To: <179962.patch.8f215822a179@nixpkgs.nixlore.dev>
References: <179962@nixpkgs.nixlore.dev> <179962.patch.8f215822a179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179962#discussion_r912416989
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/patches/prevent-output-cycle.patch b/pkgs/servers/sql/postgresql/patches/prevent-output-cycle.patch
> @@ -0,0 +1,17 @@
> +diff --git a/src/port/Makefile b/src/port/Makefile
> +index bfe1feb..1f9f0d3 100644
> +--- a/src/port/Makefile
> ++++ b/src/port/Makefile
> +@@ -152,9 +152,9 @@ pg_config_paths.h: $(top_builddir)/src/Makefile.global
> + 	echo "#define PGBINDIR \"$(bindir)\"" >$@

For some reason `sharedir` and `bindir` in `$dev/bin/pg_config` point to `$dev`.
