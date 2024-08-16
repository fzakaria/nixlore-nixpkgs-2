From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add a generic Wayland session wrapper script for login managers
Date: Fri, 16 Aug 2024 13:06:38 +0000
Message-ID: <109546.c2293477567@nixpkgs.nixlore.dev>
In-Reply-To: <109546@nixpkgs.nixlore.dev>
References: <109546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109546#issuecomment-2293477567
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think instead of making `wayland-session.service` an alias though, it might be helpful to have more specific targets (eg. `sway-session.service`, `i3-session.service`, `gnome-session.service`, ...) that either bind to a `wayland-session.target` or `xsession.target`. That way, if you have multiple DEs installed, you can scope services to only start on specific DEs.

That is nothing we should really support as it will create a lot of issues like #333747 and incompatibilities like what ssh askpass program or gpg agent pop up to use which we cannot generically solve.

> * Setup the environment (source `/etc/profile`, etc.)
> * Use `systemd-cat` for logging
> * Maybe set some Wayland specific environment variables (e.g. `XDG_CURRENT_DESKTOP`, [Wiki: Running programs natively under Wayland (swaywm/sway)](https://github.com/swaywm/sway/wiki/Running-programs-natively-under-Wayland))
> * Run `systemctl --user import-environment` for relevant environment variables (e.g. `$DBUS_SESSION_BUS_ADDRESS` but unfortunately we likely cannot set and import `$WAYLAND_DISPLAY` before running the compositor)
> * Run `systemctl --user start graphical-session.target`

Those are all only really relevant to self-built display managers like sway. Plasma 6 does all of that without us doing it ourselves.

Also this already exists at https://github.com/NixOS/nixpkgs/blob/745bed037145214b3c1612fabbbe26a3758f1fcb/nixos/modules/programs/wayland/wayland-session.nix


So I think there is not much left here to do other than cleaning some little bits up.
