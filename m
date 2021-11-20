From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] retroArchCores: remove, retroarchFull: init, retroarch: use fixed paths on "libretro_info_path"
Date: Sat, 20 Nov 2021 22:09:59 +0000
Message-ID: <146714.rc753719954@nixpkgs.nixlore.dev>
In-Reply-To: <146714.rc753718950@nixpkgs.nixlore.dev>
References: <146714@nixpkgs.nixlore.dev> <146714.rc753718950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146714#discussion_r753719954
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

BTW, even if this used to work I don't think download would do anything.

First because this is NixOS, and thanks to this a core downloaded from RetroArch servers would probably just segfault (each core is a `.so` file and are dynamically linked, however since NixOS has no FHS it wouldn't find the necessary libraries).

Second because even before this PR, `libretro_directory` was already set to a path on `/nix/store`, that is read-only, so it would fail to write the core there. I am just setting `libretro_directory` directly in the code for consistency, but it was already the default.
