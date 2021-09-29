From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/gnome: enable platform integration for Qt
Date: Wed, 29 Sep 2021 13:06:39 +0000
Message-ID: <136071.c930157406@nixpkgs.nixlore.dev>
In-Reply-To: <136071@nixpkgs.nixlore.dev>
References: <136071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136071#issuecomment-930157406
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That's not a really good idea. Unlike GTK, Qt doesn't have its own settings DB, it relies on the system to provide values. Currently, gtk platformtheme plugin is the only out-of-the-box way to set icon theme, fonts and etc for environments without its own platformtheme plugin.

Hmm, did not realize that. That indeed complicates the matters.

> Also, QGnomePlatform uses GNOME/Cinnamon gsettings while the Qt's plugin uses generic GTK methods, so qgnomeplatform is useless on e.g. MATE or Xfce.

Yeah, we might try to convince QGnomePlatform to fall back to GTK settings where possible.

> Also, when using xdgdesktopportal, you can't say Qt where to get other settings (like icon theme) from.

I wonder if an official setting key for that would be recognized:

https://github.com/flatpak/xdg-desktop-portal/blob/e4523531cfc478036fc4554e1d1f0582bb6bdf59/data/org.freedesktop.portal.Settings.xml#L30-L46

Currently, flatpak just reads GtkSettings and likely needs dconf permission:
https://gist.github.com/lmintmate/b512680c0d1ee8f41b8f43cd2c81dc2c
https://blog.tingping.se/2017/05/11/flatpak-theming.html

> And qt5ct doesn't support xdgdesktopportal (you can set it in config, but it will be reset as soon as you change something in the configurator).

Maybe that could be fixed in qt5ct or some other component?

> It's also a surprise to me that Qt doesn't uses gtk as an always-fallback, to work properly in WM-only environments without manual configuration. Maybe I should try to submit a patch to Qt to fix this, that would be a way better UX for WM users, I know a lot of them who didn't know that Qt can use system theme before I explained how to configure it to them.

Do you mean https://github.com/qt/qtbase/tree/9db7cc79a26ced4997277b5c206ca15949133240/src/plugins/platformthemes/gtk3? Does that really support GTK themes? What is the purpose of QGnomePlatform then?
