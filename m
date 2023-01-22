From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fwupd: 1.8.4 -> 1.8.9
Date: Sun, 22 Jan 2023 02:57:29 +0000
Message-ID: <212032.rc1083382967@nixpkgs.nixlore.dev>
In-Reply-To: <212032.patch.815282d1c030@nixpkgs.nixlore.dev>
References: <212032@nixpkgs.nixlore.dev> <212032.patch.815282d1c030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212032#discussion_r1083382967
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/firmware/fwupd/install-fwupdplugin-to-out.patch b/pkgs/os-specific/linux/firmware/fwupd/install-fwupdplugin-to-out.patch
> @@ -1,37 +1,48 @@
> [...]
> +diff --git a/src/meson.build b/src/meson.build
> +index ebb262224..19e333972 100644
> +--- a/src/meson.build
> ++++ b/src/meson.build
> +@@ -87,7 +87,7 @@ fwupdutil = library(
> +   ],
> +   install: true,
> +   install_rpath: libdir_pkg,

I wonder if also replacing this would allow us to drop `-Dc_link_args`.
