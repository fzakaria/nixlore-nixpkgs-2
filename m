From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] calamares: fix calamares modules, add nixos modules, and add new iso
Date: Wed, 13 Apr 2022 15:08:37 +0000
Message-ID: <161788.rc849598904@nixpkgs.nixlore.dev>
In-Reply-To: <161788.rc849141224@nixpkgs.nixlore.dev>
References: <161788@nixpkgs.nixlore.dev> <161788.rc849141224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161788#discussion_r849598904
X-GitHub-Login: jtojnar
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

Maybe it was just that it was missing from `s_extraConfigDirs`, since `XDG_CONFIG_DIRS` [looks to `/etc/xdg`](https://specifications.freedesktop.org/basedir-spec/basedir-spec-latest.html#variables), which will not have the files without them being added with `environment.etc` NixOS module. But unless I am misreading the code, I would expect `s_extraDataDirs` to be set correctly since `/run/current-system/sw/share` should already be in `XDG_DATA_DIRS`.
