From: "rollschild" <rollschild@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `nixos-rebuild switch` crashes/quits DE/WM
Date: Sat, 20 Nov 2021 03:12:23 +0000
Message-ID: <146727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146727
X-GitHub-Login: rollschild
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
While trying to upgrade the system using `nixos-rebuild switch`, it crashed/quit the window manager (I'm using Sway) and hang there with a black screen and a white cursor forever. I had to force the machine to shutdown.

After I reboot the machine, when I tried `nixos-rebuild switch` again, it would just say `could not find any previously installed systemd-boot` and exit the command, not doing any upgrade at all. I had to manually do `sudo bootctl install`, as suggested in [this discourse topic](https://discourse.nixos.org/t/could-not-find-any-previously-installed-systemd-boot/15627?u=rollschild) and reboot the machine _several times_ to finally get rid of this issue and be able to upgrade again. 

When I thought the issue went away, a couple of days later, during the process of `nixos-rebuild switch`, the WM just crashed again and the same thing happened again. Does anyone know what happened or what i did wrong?

I also created [a separate discourse topic](https://discourse.nixos.org/t/nixos-rebuild-switch-crashes-wm-de/16127) for this. Based on the replies from other users, this issue happened on KDE Plasma as well.


### Steps To Reproduce
Steps to reproduce the behavior:
1. `nixos-rebuild switch`
2. wait til the command finishes


### Expected behavior
The command successfully runs and exits, without quitting the desktop environment.

### Screenshots

![IMG_20211117_173312](https://user-images.githubusercontent.com/6456628/142712536-8ee1405e-e9c5-444f-a8a1-6bcd2a5b8a7f.jpg)

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.79, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4`
 - channels(rollschild): `""`
 - channels(root): `"nixos-21.11pre332033.715f6341195, nixpkgs-21.11pre293858.141b2b111d7"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

UPDATE:

There's a similar [issue](https://github.com/NixOS/nixpkgs/issues/145249) but I don't think it's the same exact issue because in my case there weren't any errors. Sway just automatically quit and all I saw was a black screen with a white cursor.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/146727
