From: "MikiVanousek" <MikiVanousek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `Audacity` playback cursor doesn't get updated when running under Wayland
Date: Wed, 21 Jun 2023 08:03:29 +0000
Message-ID: <238910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/238910
X-GitHub-Login: MikiVanousek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When I start playback in audacity, the cursor UI will not get updated, until something else triggers a UI update. This can be anything from, hovering over a button to clicking an empty part of the window. See [the video](https://streamable.com/gjwf1k) I made, when you see the playback cursor jump ahead repeatedly at the end, it is because I am clicking.

### Additional context
I found the problem and the workaround [here,](https://forum.audacityteam.org/t/cursor-not-moving-during-playback/56035/18) and running audacity under X11 did solve the issue.

```console
Exec=env GDK_BACKEND=x11 audacity
```

I also see these errors in the shell, but they are still there if I use the workaround:
```console
(process:472241): Gdk-CRITICAL **: 10:04:43.477: gdk_screen_get_root_window: assertion 'GDK_IS_SCREEN (screen)' failed

(process:472241): Gdk-CRITICAL **: 10:04:43.477: gdk_window_get_display: assertion 'GDK_IS_WINDOW (window)' failed

(process:472241): Gdk-CRITICAL **: 10:04:43.477: gdk_cursor_new_from_pixbuf: assertion 'GDK_IS_DISPLAY (display)' failed
```

### Notify maintainers
@lheckemann 
@veprbl 
@wegank 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.34, NixOS, 23.05 (Stoat), 23.05.885.bb8b5735d6f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(miki): `""`
 - channels(root): `"nixos-23.05, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/238910
