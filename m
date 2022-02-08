From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] packagekit: update to flakes branch
Date: Tue, 08 Feb 2022 15:18:21 +0000
Message-ID: <94055.rc801746743@nixpkgs.nixlore.dev>
In-Reply-To: <94055.patch.92a6ad8626eb@nixpkgs.nixlore.dev>
References: <94055@nixpkgs.nixlore.dev> <94055.patch.92a6ad8626eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94055#discussion_r801746743
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/packagekit/default.nix b/pkgs/tools/package-management/packagekit/default.nix
> @@ -1,52 +1,82 @@
> [...]
> -  configureFlags = [
> -    (if enableSystemd then "--enable-systemd" else "--disable-systemd")
> -    "--disable-dummy"
> -    "--disable-cron"
> -    "--enable-introspection"
> -    "--disable-offline-update"
> -    "--localstatedir=/var"
> -    "--sysconfdir=/etc"

I am afraid PackageKit will use configs from `${out}/etc` without this. We might either patch the runtime paths ([example](https://github.com/NixOS/nixpkgs/blob/dc7d431cd8f4dbd5c35698c68a0e9215176ac669/pkgs/os-specific/linux/firmware/fwupd/default.nix#L128-L133)), or hack around this using `DESTDIR` ([example](https://github.com/NixOS/nixpkgs/blob/dc7d431cd8f4dbd5c35698c68a0e9215176ac669/pkgs/desktops/gnome/core/gdm/default.nix#L139-L161)).
