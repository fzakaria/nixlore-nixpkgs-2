From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qutebrowser crashes on file dialog
Date: Wed, 13 Apr 2022 20:56:21 +0000
Message-ID: <168484.c1098480051@nixpkgs.nixlore.dev>
In-Reply-To: <168484@nixpkgs.nixlore.dev>
References: <168484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/168484#issuecomment-1098480051
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> No GSettings schemas are installed on the system

This error usually happens when a GTK application hasn't been wrapped (to run with GTK environment variables).
I guess that in this case the theme must run some GTK code inside qutebrowser environment, which doesn't have those variables. I don't think you can wrap a theme, so you could try setting them directly in your interactive shell, it's usually something like this:
```
export GIO_EXTRA_MODULES='/nix/store/<hash>-dconf-0.40.0-lib/lib/gio/modules'
export GDK_PIXBUF_MODULE_FILE='/nix/store/<hash>-librsvg-2.52.4/lib/gdk-pixbuf-2.0/2.10.0/loaders.cache'
export XDG_DATA_DIRS='/nix/store/<hash>-gtk+3-3.24.30/share/gsettings-schemas/gtk+3-3.24.30:/nix/store/<hash>-gsettings-desktop-schemas-41.0/share/gsettings-schemas/gsettings-desktop-schemas-41.0'
```
