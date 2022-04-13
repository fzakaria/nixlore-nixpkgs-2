From: "vlinkz" <vlinkz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] calamares: fix calamares modules, add nixos modules, and add new iso
Date: Wed, 13 Apr 2022 13:55:39 +0000
Message-ID: <161788.rc849513468@nixpkgs.nixlore.dev>
In-Reply-To: <161788.rc849141224@nixpkgs.nixlore.dev>
References: <161788@nixpkgs.nixlore.dev> <161788.rc849141224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161788#discussion_r849513468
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

Tested it without, seems like its necessary since by default it will look for only files within `calamares`'s nix store path, but since `calamares-nixos-extensions` is a seperate package, it can't find its `settings.conf` and will refuse to start
