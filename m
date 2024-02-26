From: "abmantis" <abmantis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nautilus doesn't know how to open files, unless launched from terminal first
Date: Mon, 26 Feb 2024 00:24:10 +0000
Message-ID: <177900.c1963121574@nixpkgs.nixlore.dev>
In-Reply-To: <177900@nixpkgs.nixlore.dev>
References: <177900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177900#issuecomment-1963121574
X-GitHub-Login: abmantis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I am having this issue with Hyprland, using wofi to launch nautilus. If it is launched from the terminal, it works fine. I already have this overlay for hyprland, but it still does not work:
> 
> This is exactly my current problem.
> 
> [This Reddit thread](https://www.reddit.com/r/NixOS/comments/1ats0bt/gnome_nautilus_weirdness/) has a similar issue and points to [this nixOS discourse](https://discourse.nixos.org/t/nautilus-not-working-properly-due-to-missing-path-in-dbus/38824/5).
> 
> The error seems, that the calling application doesn't set the PATH or DBus environment properly? At least with Hyprland (as a flake) my `hypr.conf` starts with the following, which I assume does this:
> 
> ```
> exec-once = /nix/store/xxx-dbus-1.14.10/bin/dbus-update-activation-environment --systemd DISPLAY HYPRLAND_INSTANCE_SIGNATURE WAYLAND_DISPLAY XDG_CURRENT_DESKTOP && systemctl --user stop hyprland-session.target && systemctl --user start hyprland-session.target
> ```

I forgot to leave an update here, but you are right. For me, this fixed it:
```
exec-once=dbus-update-activation-environment PATH
```
