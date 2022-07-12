From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] postgresql: Remove dev dependencies from closure
Date: Tue, 12 Jul 2022 14:40:24 +0000
Message-ID: <179962.rc919057185@nixpkgs.nixlore.dev>
In-Reply-To: <179962.patch.8f215822a179@nixpkgs.nixlore.dev>
References: <179962@nixpkgs.nixlore.dev> <179962.patch.8f215822a179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179962#discussion_r919057185
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/patches/hardcode-pg_config-paths.patch b/pkgs/servers/sql/postgresql/patches/hardcode-pg_config-paths.patch
> @@ -0,0 +1,75 @@
> [...]
> +@@ -105,8 +105,9 @@ get_configdata(const char *my_exec_path, size_t *configdata_len)
> + 	i++;
> +
> + 	configdata[i].name = pstrdup("SHAREDIR");
> +-	get_share_path(my_exec_path, path);
> +-	cleanup_path(path);
> ++	strlcpy(path, "@out@/share", sizeof(path));
> ++	/*get_share_path(my_exec_path, path);

```suggestion
```
