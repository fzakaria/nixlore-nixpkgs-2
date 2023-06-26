From: "paladhammika" <paladhammika@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GNOME and Hyprland Incompatible on NixOS
Date: Mon, 26 Jun 2023 08:20:36 +0000
Message-ID: <239886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239886
X-GitHub-Login: paladhammika
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### The bug

After much trial and error I've found that, at least on my system, enabling GNOME and Hyprland at the same time raises issues for Hyprland usage for whatever reason. It seems to do with the xdg-desktop-portal.

Using both in NixOS

```
services.xserver.desktopManager.gnome.enable = true;
programs.hyprland.enable = true;
```

Makes GTK applications sluggish. For example, the volume doesn't raise  when attempting to alter the volume with `swayosd --output-volume raise` nor do I receive a notification until about 30+ seconds later. The same with using `nwg-panel` and opening `nautilus`. Opening `wezterm` and `emacs` however is not an issue. 

I then tried to log into GNOME first and then attempt to launch Hyprland from `wezterm` which fails but then switching to the TTY and launching Hyprland worked. After using GNOME and launching serveral applications, then switching to TTY and launching Hyprland I found that this GTK sluggishness stopped. So there seems to be a disconnect with the `xdg-desktop-portal-*` or GTK in general. 

### Steps To Reproduce
Steps to reproduce the behavior:
1. Enable both of the above modules
2. Launch directly in Hyprland from the display manager
3. Try opening `nautilus` or any other GTK application

### Expected behavior
Smooth sailing in Hyprland

### Notify maintainers

@wozeparrot @fufexan

### Metadata
```
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.34, NixOS, 23.05 (Stoat), 23.05.1092.c7ff1b9b956`
 - multi-user?: `yes`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/239886
