From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Flatpak apps can't launch the default browser
Date: Tue, 06 Sep 2022 12:09:26 +0000
Message-ID: <189851.c1238060572@nixpkgs.nixlore.dev>
In-Reply-To: <189851@nixpkgs.nixlore.dev>
References: <189851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189851#issuecomment-1238060572
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Reading the source you provided, I see that OpenURI portal calls xdp_dbus_impl_app_chooser_call_choose_application. Where's that implemented? It seems this is the failing point.

That would be portal implementations like x-d-p-gtk, all of which should support Wayland (sometimes X is more of an afterthought):

https://github.com/flatpak/xdg-desktop-portal-gtk/blob/347fcd1f61e126ae77950b5d4b66ad9522aec1f2/src/externalwindow.c#L78

For https URLs, the app chooser portal should be only triggered when no default app is found, IIRC so you should start looking there.

> ```
> $ systemd-run --user --pipe gio mime x-scheme-handler/https
> Running as unit: run-u33.service
> No default applications for “x-scheme-handler/https”
> ```

This is critical, without it no portal will work. Maybe the issue is that Flatpak exports are not in the systemd service’s `XDG_DATA_DIRS` environment variable. Try checking `systemd-run --user --pipe env`.
