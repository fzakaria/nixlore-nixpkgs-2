From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add a generic Wayland session wrapper script for login managers
Date: Fri, 22 Jan 2021 18:23:39 +0000
Message-ID: <109546.c765601815@nixpkgs.nixlore.dev>
In-Reply-To: <109546@nixpkgs.nixlore.dev>
References: <109546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109546#issuecomment-765601815
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthewbauer I think we might be talking about two different things here. Or I'm missing something in the `cage` module.

My issue description is unfortunately pretty brief but the purpose of the session wrapper would be something like:
- Setup the environment (source `/etc/profile`, etc.)
- Use `systemd-cat` for logging
- Maybe set some Wayland specific environment variables (e.g. `XDG_CURRENT_DESKTOP`, https://github.com/swaywm/sway/wiki/Running-programs-natively-under-Wayland)
- Run `systemctl --user import-environment` for relevant environment variables (e.g. `$DBUS_SESSION_BUS_ADDRESS` but unfortunately we likely cannot set and import `$WAYLAND_DISPLAY` before running the compositor)
- Run `systemctl --user start graphical-session.target`

The main challenges are likely to create a good abstraction, find good defaults, and make everything as overridable/configurable as possible (without overdoing it).
