From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fwupd: 1.8.4 -> 1.8.7
Date: Wed, 16 Nov 2022 16:04:09 +0000
Message-ID: <201441.rc1024203485@nixpkgs.nixlore.dev>
In-Reply-To: <201441.rc1024173193@nixpkgs.nixlore.dev>
References: <201441@nixpkgs.nixlore.dev> <201441.rc1024173193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201441#discussion_r1024203485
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

And we also need to update `FWUPD_LIBDIR_PKG` in `meson.build`. Though I do not like how it is now mixing internal libraries with plug-ins. I [asked about it upstream](https://github.com/fwupd/fwupd/pull/5094#issuecomment-1317256391).
