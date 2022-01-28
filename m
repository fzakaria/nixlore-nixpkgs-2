From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Waybar "wlr/workspaces" module unknown
Date: Fri, 28 Jan 2022 06:23:55 +0000
Message-ID: <157101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/157101
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am using waybar (package from NixOS 21.11 stable repos) on wayfire. The module wlr/workspaces is called unknown module when the command is run via a terminal or by the wayland compositor.
```
[2022-01-28 12:54:13.804] [info] Using configuration file /home/mayo/.config/waybar/config_wayfire
[2022-01-28 12:54:13.804] [info] Using CSS file /home/mayo/.config/waybar/style_wayfire.css
[2022-01-28 12:54:13.813] [warning] module wlr/workspaces: Unknown module: wlr/workspaces
[2022-01-28 12:54:13.819] [warning] As using a timezone, some format args may be missing as the date library haven't got a release since 2018.
[2022-01-28 12:54:13.822] [warning] For a functional tray you must have libappindicator-* installed and export XDG_CURRENT_DESKTOP=Unity

** (waybar:156737): WARNING **: 12:54:13.846: gtk-layer-shell v0.6.0 may not work on GTK v3.24.30. If you experience crashes, check https://github.com/wmww/gtk-layer-shell/blob/master/compatibility.md
[2022-01-28 12:54:13.992] [info] Bar configured (width: 1920, height: 50) for output: eDP-1
```
Adding `wlr/workspaces` in waybar config file `~/.config/waybar/<name_of_config_file>` will reproduce the error.

### Info:

Waybar v0.9.9

Wayfire 0.7.2

NixOS 21.11

### Expected Behaviour:

Workspaces show in waybar as normal.

### Notify maintainers
@Synthetica9 @lovesegfault @FlorianFranzen @minijackson

### Output for `nix-shell -p nix-info --run "nix-info -m"`
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
these paths will be fetched (0.06 MiB download, 0.30 MiB unpacked):
  /nix/store/q6ayjwizl0xcbvknkcksy5g4n1ipa6b1-bash-interactive-5.1-p8-dev
copying path '/nix/store/q6ayjwizl0xcbvknkcksy5g4n1ipa6b1-bash-interactive-5.1-p8-dev' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.2-xanmod1-tt, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(root): `"nixos-21.11.335481.604c44137d9"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Thank you

---
GitHub: https://github.com/NixOS/nixpkgs/issues/157101
