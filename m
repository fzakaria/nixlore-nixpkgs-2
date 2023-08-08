From: "Hubro" <Hubro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: insync does not start
Date: Tue, 08 Aug 2023 22:32:32 +0000
Message-ID: <236365.c1670402804@nixpkgs.nixlore.dev>
In-Reply-To: <236365@nixpkgs.nixlore.dev>
References: <236365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/236365#issuecomment-1670402804
X-GitHub-Login: Hubro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@benwbooth Did this resolve the issue for you? I just installed Insync on a fresh NixOS box and I'm having (ostensibly) the same issue on Hyprland:

```
$ insync start --no-daemon --debug 0
Using Wayland-EGL
xkbcommon: ERROR: couldn't find a Compose file for locale "en_US.UTF-8" (mapped to "en_US.UTF-8")
QSystemTrayIcon::setVisible: No Icon set
INFO     2023-08-09 00:17:27,568 [mainlogs:_log_run:138] Core(app_version=3.8.6.50504, platform=Linux-x86_64-nixos/23.05) initialized
INFO     2023-08-09 00:17:27,579 [mainsettings:_load_settings:236] Loaded settings, machine fingerprint = ...
INFO     2023-08-09 00:17:27,644 [inotify_manager:__init__:132] INotifyManager FS_ENCODING: utf-8
INFO     2023-08-09 00:17:27,644 [fswatcher:_start:57] LinuxFSWatcher._start
INFO     2023-08-09 00:17:27,644 [inotify_manager:_pull_loop:315] Inotify loop enter
INFO     2023-08-09 00:17:27,673 [fswatcher:watch:77] watch origin: /home/tomas/Cloud
INFO     2023-08-09 00:17:27,676 [app:start_core:65] core started
INFO     2023-08-09 00:17:27,676 [unix_socket_server:start:106] unix socket server thread start
INFO     2023-08-09 00:17:28,979 [licensework:_do:95] License received: ...
```

Nothing seems to happen, but I can see the insync processes running, so it's a GUI issue.

If I force it to launch using xwayland, it works:

```
$ xwayland-run insync start --no-daemon --debug 0
QSystemTrayIcon::setVisible: No Icon set
INFO     2023-08-09 00:22:43,105 [mainlogs:_log_run:138] Core(app_version=3.8.6.50504, platform=Linux-x86_64-nixos/23.05) initialized
INFO     2023-08-09 00:22:43,116 [mainsettings:_load_settings:236] Loaded settings, machine fingerprint = ...
INFO     2023-08-09 00:22:43,179 [inotify_manager:__init__:132] INotifyManager FS_ENCODING: utf-8
INFO     2023-08-09 00:22:43,179 [fswatcher:_start:57] LinuxFSWatcher._start
INFO     2023-08-09 00:22:43,180 [inotify_manager:_pull_loop:315] Inotify loop enter
INFO     2023-08-09 00:22:43,207 [fswatcher:watch:77] watch origin: /home/tomas/Cloud
INFO     2023-08-09 00:22:43,209 [app:start_core:65] core started
INFO     2023-08-09 00:22:43,216 [unix_socket_server:start:106] unix socket server thread start
INFO     2023-08-09 00:22:44,311 [licensework:_do:95] License received: ...
```

Where `xwayland-run` is:

```sh
#!/usr/bin/env bash
#
# Convenience script for forcing an application to run in xwayland
#

unset WAYLAND_DISPLAY XDG_BACKEND XDG_SESSION_TYPE QT_QPA_PLATFORM GDK_BACKEND

exec "$@"
```

However, the tray icon is a white piece of paper rather than the actual Insync logo:

![image](https://github.com/NixOS/nixpkgs/assets/597206/4d27ddd7-4eab-4e42-8059-5ffa53370c34)

(For reference, this is currently my system: https://gist.github.com/Hubro/f0baca5792f73d2ed20a16d52eef59a1)
