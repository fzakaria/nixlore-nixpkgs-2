From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fwupd: 1.8.4 -> 1.8.9
Date: Sun, 22 Jan 2023 03:03:17 +0000
Message-ID: <212032.rc1083383385@nixpkgs.nixlore.dev>
In-Reply-To: <212032.rc1083383041@nixpkgs.nixlore.dev>
References: <212032@nixpkgs.nixlore.dev> <212032.rc1083383041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212032#discussion_r1083383385
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/firmware/fwupd/install-fwupdplugin-to-out.patch b/pkgs/os-specific/linux/firmware/fwupd/install-fwupdplugin-to-out.patch
> @@ -1,37 +1,48 @@
> [...]
>     ],
>     link_args: cc.get_supported_link_arguments([vflag]),
>     link_depends: fwupdplugin_mapfile,
> --  install: true
> -+  install: true,
> -+  install_dir: bindir / '..' / 'lib',
> +-  install_dir: libdir_pkg,
> ++  install_dir: bindir / '..' / 'lib' / f'fwupd-@fwupd_version@',

At this point it would be so much easier to just combine out and lib.
