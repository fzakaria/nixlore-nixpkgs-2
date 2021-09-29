From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/gnome: enable platform integration for Qt
Date: Wed, 29 Sep 2021 01:16:12 +0000
Message-ID: <136071.c929742691@nixpkgs.nixlore.dev>
In-Reply-To: <136071@nixpkgs.nixlore.dev>
References: <136071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136071#issuecomment-929742691
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In the future, we could remove the GTK dependency from Qt to fix the crashes on non-{GNOME,Pantheon} environments. Then, users would be able to choose between non-native Qt dialogue or native one facilitated by XDG portals (e.g. through setting `QT_QPA_PLATFORMTHEME` to either `qgnomeplatform`, or `xdgdesktopportal`).

That's not a really good idea. Unlike GTK, Qt doesn't have its own settings DB, it relies on the system to provide values. Currently, gtk platformtheme plugin is the only out-of-the-box way to set icon theme, fonts and etc for environments without its own platformtheme plugin. Also, QGnomePlatform uses GNOME/Cinnamon gsettings while the Qt's plugin uses generic GTK methods, so qgnomeplatform is useless on e.g. MATE or Xfce.

The only alternative for these envrionments is qt5ct, but it's a third-party plugin and in most cases you don't need it (you can set Qt style via QT_STYLE_OVERRIDE, all other settings via GTK configurators).

Also, when using xdgdesktopportal, you can't say Qt where to get other settings (like icon theme) from. And qt5ct doesn't support xdgdesktopportal (you can set it in config, but it will be reset as soon as you change something in the configurator).

It's also a surprise to me that Qt doesn't uses gtk as an always-fallback, to work properly in WM-only environments without manual configuration. Maybe I should try to submit a patch to Qt to fix this, that would be a way better UX for WM users, I know a lot of them who didn't know that Qt can use system theme before I explained how to configure it to them.
