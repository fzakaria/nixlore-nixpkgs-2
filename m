From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] retroarch: 1.9.2 -> 1.9.13.2
Date: Fri, 19 Nov 2021 02:52:00 +0000
Message-ID: <146575.rc752826236@nixpkgs.nixlore.dev>
In-Reply-To: <146575.patch.0f35690b7355@nixpkgs.nixlore.dev>
References: <146575@nixpkgs.nixlore.dev> <146575.patch.0f35690b7355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146575#discussion_r752826236
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/retroarch/fix-paths.patch b/pkgs/misc/emulators/retroarch/fix-paths.patch
> @@ -0,0 +1,19 @@
> [...]
> ++   // Ignore config paths and use the values from /nix/store instead
> ++   settings_t *settings = config_st;
> ++   fill_pathname_expand_special(settings->paths.directory_libretro,
> ++         "@libretro_directory@",
> ++         sizeof(settings->paths.directory_libretro));
> ++   fill_pathname_expand_special(settings->paths.path_libretro_info,
> ++         "@libretro_info_path@",
> ++         sizeof(settings->paths.path_libretro_info));

Another option would be to patch `retroarch.cfg` like I did with the `menu_show_core_updater`. However this would create an issue that every time someone bumped this package, they would need to delete their `retroarch.cfg` file, or at least remove the `libretro_diretory` and `libretro_info_path` options.
