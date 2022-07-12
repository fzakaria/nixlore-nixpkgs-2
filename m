From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] postgresql: Remove dev dependencies from closure
Date: Tue, 12 Jul 2022 16:14:32 +0000
Message-ID: <179962.rc919160535@nixpkgs.nixlore.dev>
In-Reply-To: <179962.rc919057098@nixpkgs.nixlore.dev>
References: <179962@nixpkgs.nixlore.dev> <179962.rc919057098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179962#discussion_r919160535
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/patches/hardcode-pg_config-paths.patch b/pkgs/servers/sql/postgresql/patches/hardcode-pg_config-paths.patch
> @@ -0,0 +1,75 @@
> [...]
> +@@ -42,11 +42,11 @@ get_configdata(const char *my_exec_path, size_t *configdata_len)
> + 	configdata = (ConfigData *) palloc(*configdata_len * sizeof(ConfigData));
> +
> + 	configdata[i].name = pstrdup("BINDIR");
> +-	strlcpy(path, my_exec_path, sizeof(path));
> +-	lastsep = strrchr(path, '/');
> ++	strlcpy(path, "@out@/bin", sizeof(path));
> ++	/*lastsep = strrchr(path, '/');

I think this was probably done to minimize diffs but it won’t help much.
