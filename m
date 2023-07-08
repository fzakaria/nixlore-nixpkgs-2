From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Apps launched by xdg-open can misbehave when called from FHS envs or wrapped programs
Date: Sat, 08 Jul 2023 10:05:24 +0000
Message-ID: <160923.c1627038186@nixpkgs.nixlore.dev>
In-Reply-To: <160923@nixpkgs.nixlore.dev>
References: <160923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160923#issuecomment-1627038186
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Though neither the `dbus-sway-environment` or `configure-gtk` parts affected the behavior, so I no longer have them.

You do need something like `dbus-sway-environment` (or at least have sway run `dbus-update-activation-environment --systemd --all`) but make sure it includes all environment variables from your sway config, not just `WAYLAND_DISPLAY` (some like `XDG_DATA_DIRS` and `PATH` are also needed for the portal xdg-open to work correctly)

Ideally we make the NixOS module automatically handle all that, but sway is kinda a diy sort of thing, so portals are not quite functional out-of-the-box in your NixOS config

You can use the command `systemd-run --user -t gio mime x-scheme-handler/https` to test whether it'll work in a portal or not, since it should roughly emulate the environment the portal runs in
