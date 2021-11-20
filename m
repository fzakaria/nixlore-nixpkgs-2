From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] retroArchCores: remove, retroarchFull: init, retroarch: use fixed paths on "libretro_info_path"
Date: Sat, 20 Nov 2021 22:06:43 +0000
Message-ID: <146714.rc753719658@nixpkgs.nixlore.dev>
In-Reply-To: <146714.rc753719592@nixpkgs.nixlore.dev>
References: <146714@nixpkgs.nixlore.dev> <146714.rc753719592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146714#discussion_r753719658
X-GitHub-Login: thiagokokada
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

No, this is just a enum. This is exactly the part of the code that sets the `g_defaults` global (that stores the default values) to the default.

I tried to set it before but got either a compilation failure or segfault (don't remember exactly).
