From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fcitx5: autostart with xserver
Date: Thu, 17 Jun 2021 11:15:20 +0000
Message-ID: <125303.c863152193@nixpkgs.nixlore.dev>
In-Reply-To: <125303@nixpkgs.nixlore.dev>
References: <125303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125303#issuecomment-863152193
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There is not a dir named /etc/xdg/autostart,

They are linked to `/run/current-system/sw/etc/xdg/autostart` (through `environment.pathsToLink`), and are accessable for desktop managers from `$XDG_CONFIG_DIRS`. This directory *SHOULD* work, since there are many services rely on it, including  `plasmashell` itself for KDE. 

There might be some issues in your config to make it failed to start. But it works for me without this PR.

> there is only one daemon of fcitx5 started on my machine with systemd

It depends on your desktop manager that if `autostart` is launched using systemd. For KDE, [a special config](https://invent.kde.org/plasma/plasma-workspace/-/wikis/Plasma-and-the-systemd-boot#enabling) should be enabled to use systemd to start these desktop files, otherwise, KDE launch them by itself.

Also, of course, only one `fcitx5` instance can be started *SUCCESSFULLY*, since the later one must fail with colliding dbus name. If your DM starts the autostart file before the systemd service, the systemd service fails. So it is kind of racing and is not a deterministic failure in my case.

I'm on `21.11.20210610.432fc2d (Porcupine)` (432fc2d9a67f92e05438dff5fdc2b39d33f77997)
