From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] postgresql: Remove dev dependencies from closure
Date: Sat, 09 Dec 2023 16:04:45 +0000
Message-ID: <179962.rc1421439794@nixpkgs.nixlore.dev>
In-Reply-To: <179962.patch.8f215822a179@nixpkgs.nixlore.dev>
References: <179962@nixpkgs.nixlore.dev> <179962.patch.8f215822a179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179962#discussion_r1421439794
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/patches/hardcode-pg_config-paths.patch b/pkgs/servers/sql/postgresql/patches/hardcode-pg_config-paths.patch
> @@ -0,0 +1,70 @@
> [...]
> + 	i++;
> +
> +@@ -117,7 +112,7 @@ get_configdata(const char *my_exec_path, size_t *configdata_len)
> + 	i++;
> +
> + 	configdata[i].name = pstrdup("PGXS");
> +-	get_pkglib_path(my_exec_path, path);
> ++	strlcpy(path, "/dev/null", sizeof(path));

What's the rationale in here to make this `/dev/null` first and then replace that with `@dev@`?
