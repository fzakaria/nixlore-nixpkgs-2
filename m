From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [20.03] Nautilus unable to open GVFS paths
Date: Mon, 13 Jul 2020 18:23:46 +0000
Message-ID: <89542.c657717261@nixpkgs.nixlore.dev>
In-Reply-To: <89542@nixpkgs.nixlore.dev>
References: <89542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89542#issuecomment-657717261
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would not expect Nautilus update to fix this, see the [changes](https://ftp.gnome.org/pub/GNOME/sources/nautilus/3.34/nautilus-3.34.3.news) for that release:
> 
> > Major changes in 3.34.3:
> > 
> > * Revert icon emblem fixes in order to prevent performance issues (António Fernandes)
> > * Fix crashes often happening when searching (Ondrej Holy)
> > * Fix crashes after conflict dialog response (Ondrej Holy)
> 
> The reason it works is likely that gvfs module is added to `GIO_EXTRA_MODULES` by the shell but not by the wrapper. We need to add it to the wrapper.

I can confirm this that when I use the contents of the GIO_EXTRA_MODULES variable used by the shell, Nautilus seems to work well even with the older version:

```
onny@tuxzentrale ~> nautilus --version

(org.gnome.Nautilus:13120): dbind-WARNING **: 20:20:15.138: AT-SPI: Error retrieving accessibility bus address: org.freedesktop.DBus.Error.ServiceUnknown: The name org.a11y.Bus was not provided by any .service files
GNOME nautilus 3.34.2

onny@tuxzentrale ~> env GIO_EXTRA_MODULES="/nix/store/7fnxbqf0mwj64549h4z2d9zbxsmb3ip6-gvfs-1.42.2/lib/gio/modules:/nix/store/xy4bmni2icmrcjdrxjyxvv5msl7djpzv-dconf-0.34.0-lib/lib/gio/modules" nautilus
``` 
:+1: 

So hopefully gvfs gio modules would be added to ``GIO_EXTRA_MODULES`` as soon ``gvfs`` is part of Nautilus ``buildInputs`` :)
