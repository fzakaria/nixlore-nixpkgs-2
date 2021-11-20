From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] retroArchCores: remove, retroarchFull: init, retroarch: use fixed paths on "libretro_info_path"
Date: Sat, 20 Nov 2021 22:05:36 +0000
Message-ID: <146714.rc753719592@nixpkgs.nixlore.dev>
In-Reply-To: <146714.patch.03e35cfb6579@nixpkgs.nixlore.dev>
References: <146714@nixpkgs.nixlore.dev> <146714.patch.03e35cfb6579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146714#discussion_r753719592
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/retroarch/0002-Use-fixed-paths-on-libretro_info_path.patch b/pkgs/misc/emulators/retroarch/0002-Use-fixed-paths-on-libretro_info_path.patch
> @@ -0,0 +1,80 @@
> [...]
> +@@ -1815,8 +1815,8 @@ static void frontend_unix_get_env(int *argc,
> +       strcpy_literal(base_path, "retroarch");
> + #endif
> +
> +-   fill_pathname_join(g_defaults.dirs[DEFAULT_DIR_CORE], base_path,
> +-         "cores", sizeof(g_defaults.dirs[DEFAULT_DIR_CORE]));
> ++   fill_pathname_join(g_defaults.dirs[DEFAULT_DIR_CORE], "@libretro_directory@",
> ++         "", sizeof(g_defaults.dirs[DEFAULT_DIR_CORE]));

Could we set the DEFAULT_DIR_CORE constant instead? If I understand this, it is assuming the default is unset?
