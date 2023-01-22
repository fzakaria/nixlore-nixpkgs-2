From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fwupd: 1.8.4 -> 1.8.9
Date: Sun, 22 Jan 2023 02:51:10 +0000
Message-ID: <212032.rc1083382520@nixpkgs.nixlore.dev>
In-Reply-To: <212032.patch.815282d1c030@nixpkgs.nixlore.dev>
References: <212032@nixpkgs.nixlore.dev> <212032.patch.815282d1c030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212032#discussion_r1083382520
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/firmware/fwupd/install-fwupdplugin-to-out.patch b/pkgs/os-specific/linux/firmware/fwupd/install-fwupdplugin-to-out.patch
> @@ -1,37 +1,57 @@
> [...]
> +--- a/plugins/modem-manager/meson.build
> ++++ b/plugins/modem-manager/meson.build
> +@@ -26,7 +26,7 @@ shared_module('fu_plugin_modem_manager',
> +   include_directories: plugin_incdirs,
> +   install: true,
> +   install_rpath: libdir_pkg,
> +-  install_dir: libdir_pkg,
> ++  install_dir: bindir / '..' / 'lib',

`libdir_pkg` is `'lib' / f'fwupd-@fwupd_version@'`
