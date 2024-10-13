From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Apps launched by xdg-open can misbehave when called from FHS envs or wrapped programs
Date: Sun, 13 Oct 2024 03:14:49 +0000
Message-ID: <160923.c2408801378@nixpkgs.nixlore.dev>
In-Reply-To: <160923@nixpkgs.nixlore.dev>
References: <160923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160923#issuecomment-2408801378
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm really struggling with debugging DBus here. Is it possible that kde / xdg-desktop-portal-kde just doesn't implement OpenURI, and when gdbus tries to call it gdbus just falls back to gio which then uses a default gnome config?

Just to clear it, the portal doesn't ask backends for the default application, it always uses glib to retrieve the default application and the list of applications. Backends are called only when the frontend wants to present app chooser dialog and backends get the apps list from the frontend which in turn gets it from glib.

In other words, when you let portal handle your application defaults, you in fact let glib handle them. Which is not a bad thing I would say as xdg-open's offload to DE binaries with custom MIME handling is beating desktop Linux for a long time. While glib always follows mime-apps-spec.

Plasma 5 used a custom way to handle initial defaults (`InitialPreference` key in .desktop files) while Plasms 6 follows mime-apps-spec in this regard. With Plasma 6, the existing of `/run/current-system/sw/share/applications/kde-mimeapps.list` and xdg-desktop-portal having `XDG_CURRENT_DESKTOP=KDE` in its environment and `/run/current-system/sw/share` being in `XDG_DATA_DIRS` should be enough for proper defaults to be used (could be checked with `sudo cat /proc/$(pgrep -f /xdg-desktop-portal\$)/environ | tr '\0' '\n' | grep -e XDG_CURRENT_DESKTOP -e XDG_DATA_DIRS`).
