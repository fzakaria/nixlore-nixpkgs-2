From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Decoupling desktopManagers/displayManagers from xorg
Date: Mon, 02 Nov 2020 22:42:02 +0000
Message-ID: <102542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102542
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently `desktopManager`s and `displayManager`s are part of the `serivces.xserver` namespace.

This is problematic as there are greeters such as `slimd` and `greetd` that support wayland and can run independently of X11.

The same is true for some `desktopManager`s such as gnome

A solution must be found that allows the user to choose the display server (wayland, xorg) and have the displayManager/desktopManager use it

I propose:

- moving `services.xserver.displayManagers` and `services.xserver.desktopManagers` into `services.displayManagers` and `services.desktopManagers`
- adding assertions to both `displayManager`s and `desktopManager`s that check if a supported `displayServer` is enabled
- adding the `services.displayServer` namespace which would include `xorg` and `wayland`, so that `services.displayServer.wayland.enable = true;` would enable all required services that need to be enabled in order to make Wayland work for example

---
GitHub: https://github.com/NixOS/nixpkgs/issues/102542
