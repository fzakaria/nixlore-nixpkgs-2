From: "dixslyf" <dixslyf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `~/.xsession` takes priority over selected X session in display manager
Date: Fri, 09 Sep 2022 07:22:59 +0000
Message-ID: <190442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/190442
X-GitHub-Login: dixslyf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When using a display manager, `~/.xsession` is always executed if it exists instead of the session selected in the display manager. This is due to [this section](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/x11/display-managers/default.nix#L96) in the `xsession-wrapper` script.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Enable a display manager and a desktop manager / window manager.
2. Create `~/.xsession` and make it executable. Contents can be anything.
3. Select the enabled desktop manager / window manager in the display manager, then login.
4. `~/.xsession` is executed instead of the session command for the selected desktop manager / window manager.

### Expected behavior
`~/.xsession` should not have higher priority than the selected session.

Ideally, it should have its own option in the display manager, though this seems tricky to implement as the user may not have an `~/.xsession`. There seems to have been an attempt to implement this (#68371) back in 2019, but it did not get merged in the end.

From what I've gathered, Ubuntu and Debian have a sort of `Xsession` system, detailed [here](https://manpages.ubuntu.com/manpages/kinetic/man5/Xsession.5.html). Essentially, they use a global `Xsession` script (which can be configured) that executes and sources a bunch of other scripts. One of these scripts determines which desktop manager / window manager to start &mdash; in particular, if `~/.xsession` or `~/.Xsession` doesn't exist, it tries a few fallbacks (`/usr/bin/x-session-manager`, `/usr/bin/x-window-manager` and `/usr/bin/x-terminal-emulator` in that order) before aborting with an error if even those don't exist. In the display manager, there is a `Default System Session` entry that causes the above described to execute, as described [here](https://wiki.ubuntu.com/CustomXSession).

### Additional context
For my use case, I use `home-manager`'s `xsession.windowManager.bpswm` to set up `bspwm` as my window manager. I also use SDDM and the option `services.xserver.desktopManager.runXdgAutostartIfNone = true` in my NixOS configuration, but because `home-manager` writes `~/.xsession` and the implementation of `services.xserver.desktopManager.runXdgAutostartIfNone = true` writes to the script called by the systemwide `.desktop` session file, `~/.xsession` takes precedence and the autostart code never gets run. Same thing for `services.xserver.desktopManager.wallpaper.mode`.

Of course, I am also unable to switch to a different session when `home-manager` manages my `xsession` &mdash; another `home-manager` user has made an issue about this in the `home-manager` repo (nix-community/home-manager#391). It is possible to work around, but it's not very intuitive nor pretty.

Slightly different issue, but related &mdash; users who wish to only use `~/.xsession` without enabling any other sessions are also unable to do so, as reported in #177555. Current workaround is to just enable some other session that they aren't going to use so that there is at least one entry in the display manager.

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.19.1-xanmod1, NixOS, 22.11 (Raccoon), 22.11.20220901.2da64a8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Using `nixos-unstable`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/190442
