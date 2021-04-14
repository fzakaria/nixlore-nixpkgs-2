From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sway (1.6) / wlroots (0.13.0) broke screen sharing and gnome3 pinentry popups
Date: Wed, 14 Apr 2021 18:18:49 +0000
Message-ID: <119445.c819732923@nixpkgs.nixlore.dev>
In-Reply-To: <119445@nixpkgs.nixlore.dev>
References: <119445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119445#issuecomment-819732923
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm the gnome3 pinentry (`gcr-prompter`) issue (wasn't aware of it but can reproduce it).

I'm not using screen sharing on Wayland (yet) so unfortunately I cannot have a look into that.
cc @minijackson (`xdg-desktop-portal-wlr`): FYI, in case you use Sway and can reproduce this.

**Edit:** Might be unrelated but yesterday I've also had a `swaylock` crash:
```
swaylock[70568]: swaylock: ../main.c:1183: main: Assertion `state.compositor && state.layer_shell && state.shm' failed.
systemd-coredump[70617]: Process 70568 (swaylock) of user 1001 dumped core.
```

Another thing that changed with Sway 1.6: `$WAYLAND_DISPLAY` now "defaults" to `wayland-1` (https://github.com/swaywm/sway/blob/1.6/sway/server.c#L166) while it was previously `wayland-0`. This shouldn't matter (**edit:** nope, turns out that it does really matter :o :D) but I didn't reboot my system and noticed that at least the `dbus-daemon` still has `WAYLAND_DISPLAY=wayland-0` (if the environment from that process is inherited to start `gcr-prompter` then that would certainly seem like a problem but only then). That's all I can say for today.
