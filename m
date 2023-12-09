From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] postgresql: Remove dev dependencies from closure
Date: Sat, 09 Dec 2023 18:40:26 +0000
Message-ID: <179962.rc1421504758@nixpkgs.nixlore.dev>
In-Reply-To: <179962.rc1421440045@nixpkgs.nixlore.dev>
References: <179962@nixpkgs.nixlore.dev> <179962.rc1421440045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179962#discussion_r1421504758
X-GitHub-Login: jtojnar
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

It is passed by value, is not it? We could pass a pointer to it if we want to avoid copying the whole struct but I do not think this is worth it – the functions will probably only be called at extension build time and compiler might inline the function anyway.
