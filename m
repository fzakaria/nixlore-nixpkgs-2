From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] retroArchCores: remove, retroarchFull: init, retroarch: use fixed paths on "libretro_info_path"
Date: Sat, 20 Nov 2021 22:04:29 +0000
Message-ID: <146714.rc753719482@nixpkgs.nixlore.dev>
In-Reply-To: <146714.rc753718950@nixpkgs.nixlore.dev>
References: <146714@nixpkgs.nixlore.dev> <146714.rc753718950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146714#discussion_r753719482
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/retroarch/0001-Disable-menu_show_core_updater.patch b/pkgs/misc/emulators/retroarch/0001-Disable-menu_show_core_updater.patch
> @@ -0,0 +1,25 @@
> [...]
> +--- a/retroarch.cfg
> ++++ b/retroarch.cfg
> +@@ -681,7 +681,7 @@
> + # menu_show_online_updater = true
> +
> + # If disabled, will hide the ability to update cores (and core info files) inside the menu.
> +-# menu_show_core_updater = true
> ++menu_show_core_updater = false

No, it just disable the UI to download new cores, that didn't work anyway since it doesn't connect to the RetroArch core servers (it would just show the cores that you already have installed). I don't know if this used to work, but at least the situation from version 1.8.5 (the version that was on `master` before I started updating and refactor everything) was already like this.

You can still re-enable this manually though, and this is respected on the next boot. But it will be useless.
