From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] postgresql: Remove dev dependencies from closure
Date: Sat, 09 Dec 2023 18:57:11 +0000
Message-ID: <179962.rc1421506603@nixpkgs.nixlore.dev>
In-Reply-To: <179962.rc1421440045@nixpkgs.nixlore.dev>
References: <179962@nixpkgs.nixlore.dev> <179962.rc1421440045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179962#discussion_r1421506603
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/patches/hardcode-pg_config-paths.patch b/pkgs/servers/sql/postgresql/patches/hardcode-pg_config-paths.patch
> @@ -0,0 +1,70 @@
> [...]
> +--- a/src/bin/pg_config/pg_config.c
> ++++ b/src/bin/pg_config/pg_config.c
> +@@ -112,6 +112,11 @@ advice(void)
> + 	fprintf(stderr, _("Try \"%s --help\" for more information.\n"), progname);
> + }
> + 
> ++static char*
> ++get_config_val(ConfigData configdata) {

meh, I mixed them up, I meant pass-by-value and wanted to ask why :upside_down_face:
