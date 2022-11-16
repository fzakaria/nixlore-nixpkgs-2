From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fwupd: 1.8.4 -> 1.8.7
Date: Wed, 16 Nov 2022 15:40:26 +0000
Message-ID: <201441.rc1024173193@nixpkgs.nixlore.dev>
In-Reply-To: <201441.patch.054380645ea8@nixpkgs.nixlore.dev>
References: <201441@nixpkgs.nixlore.dev> <201441.patch.054380645ea8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201441#discussion_r1024173193
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/firmware/fwupd/0002-nixos-install-fwupdplugin-to-out.patch b/pkgs/os-specific/linux/firmware/fwupd/0002-nixos-install-fwupdplugin-to-out.patch
> @@ -0,0 +1,73 @@
> [...]
> +--- a/src/meson.build
> ++++ b/src/meson.build
> +@@ -87,7 +87,7 @@ fwupdutil = library(
> +   ],
> +   install: true,
> +   install_rpath: libdir_pkg,
> +-  install_dir: libdir_pkg,
> ++  install_dir: bindir / '..' / 'lib',

`libdir_pkg` is `'lib' / f'fwupd-@fwupd_version@'`
