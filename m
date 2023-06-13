From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Apps launched by xdg-open can misbehave when called from FHS envs or wrapped programs
Date: Tue, 13 Jun 2023 17:45:26 +0000
Message-ID: <160923.c1589764695@nixpkgs.nixlore.dev>
In-Reply-To: <160923@nixpkgs.nixlore.dev>
References: <160923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160923#issuecomment-1589764695
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LunNova

> What's the correct way to do this?

> ```
> services.xserver.windowManager.i3.extraSessionCommands = ''
>       systemctl --user import-environment PATH
>     '';
> ```

As far as I know, using either `dbus-update-activation-environment --systemd` (which updates the systemd user session environment) or `systemctl --user import-environment` is the correct way to do that

I did think about making a PR to add `/run/current-system/sw/bin` to the default `PATH` for the `xdg-desktop-portal` systemd user service to avoid having to import `PATH`, but to be honest importing `PATH` (as well as `XDG_DATA_DIRS`, etc.) in each window manager's config is probably the more "correct" fix and I believe is what GNOME shell does
