From: "vlinkz" <vlinkz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] calamares: fix calamares modules, add nixos modules, and add new iso
Date: Wed, 13 Apr 2022 15:25:49 +0000
Message-ID: <161788.rc849617656@nixpkgs.nixlore.dev>
In-Reply-To: <161788.rc849141224@nixpkgs.nixlore.dev>
References: <161788@nixpkgs.nixlore.dev> <161788.rc849141224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161788#discussion_r849617656
X-GitHub-Login: vlinkz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/calamares/nixos-extensions-paths.patch b/pkgs/tools/misc/calamares/nixos-extensions-paths.patch
> @@ -0,0 +1,46 @@
> [...]
> +     s_haveExtraDirs = !( s_extraConfigDirs.isEmpty() && s_extraDataDirs.isEmpty() );
> + }
> +
> ++void
> ++setNixosDirs()
> ++{
> ++    s_extraConfigDirs << "/run/current-system/sw/share/calamares/";
> ++    s_extraDataDirs << "/run/current-system/sw/share/calamares/";

I would expect it to work as well, `/run/current-system/sw/share` is in `XDG_DATA_DIRS`, and `XDG_DATA_DIRS` is searched in [Dirs.cpp](https://github.com/calamares/calamares/blob/69e00d181a00c375542f88e8d7fb32021575232f/src/libcalamares/utils/Dirs.cpp#L113), but for some reason it  isn't finding `/run/current-system/sw/share/calamares/settings.conf`. I think this is because `settings.conf` is searched with [`XDG_CONFIG_DIRS` instead](https://github.com/calamares/calamares/blob/69e00d181a00c375542f88e8d7fb32021575232f/src/libcalamares/utils/Dirs.cpp#L112).
