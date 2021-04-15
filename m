From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sway (1.6) / wlroots (0.13.0) broke screen sharing and gnome3 pinentry popups
Date: Thu, 15 Apr 2021 15:11:43 +0000
Message-ID: <119445.c820507505@nixpkgs.nixlore.dev>
In-Reply-To: <119445@nixpkgs.nixlore.dev>
References: <119445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119445#issuecomment-820507505
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, so I've had a closer look at this and all of my issues where surprisingly related to the `$WAYLAND_DISPLAY` change.

I've executed `dbus-update-activation-environment WAYLAND_DISPLAY` and now the Gnome3 Pinentry (`gcr-prompter`) works again. I guess that should fix the screen sharing issues too.

There are two things that surprised me:
1) I'd assume some of you did reboot and in my case `dbus-deamon` should've had the correct `WAYLAND_DISPLAY` due to our `dbus-run-session` (which should've caused my `dbus-daemon` to be "restarted" as well)
2) My systemd unit for swaylock uses neither D-Bus nor does it hard-code `WAYLAND_DISPLAY`

So I wondered where the `wayland-0` comes from so I had a quick look at the Wayland source-code and, indeed, it's the default if `$WAYLAND_DISPLAY` isn't set: https://gitlab.freedesktop.org/wayland/wayland/-/blob/1.19.0/src/wayland-client.c#L969

So it seems like Sway's `WAYLAND_DISPLAY` change is much more severe than I though and causes (all of) these regressions (but the change makes sense as this reveals that it was basically always "broken" as it worked with a default value instead of properly via `WAYLAND_DISPLAY`).

For a quick fix it should be enough to add `exec dbus-update-activation-environment WAYLAND_DISPLAY` to your `~/.config/sway/config` (I already had `exec systemctl --user import-environment WAYLAND_DISPLAY DISPLAY DBUS_SESSION_BUS_ADDRESS SWAYSOCK` in there, which is useful as well). However, to fix this properly we need to find a nice solution for Nixpkgs.
