From: "NoelGisler" <NoelGisler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nvidia Drivers disables Wayland on GNOME-43
Date: Sun, 27 Nov 2022 21:42:51 +0000
Message-ID: <203355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/203355
X-GitHub-Login: NoelGisler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
when i import my Nvidia Configuration (hardware.opengl.enable + services.xserver.videoDrivers = "nvidia"), i can't enable Wayland anymore in the Login Screen. the small gear in the bottom right corner just disappears.

### Steps, To Reproduce
Steps to reproduce the behavior:
1. copy gnome config from NixOS website
2. copy Nvidia Config from NixOS Website, grey out the optional part
3. put both configs into seperate files
4. import files from main config
5. build config from flake with nixpkgs = unstable channel
6. gear disappears in login screen
optional:
7. disable nvidia config import
8. be able to enable wayland in gear in login screen

### Expected behavior
i should still be able to use Wayland when using the proprietary Nvidia Drivers

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
i'm pretty sure it still worked a few days ago. i was able to once log in using wayland, but then not anymore afterwards.
i'm pretty sure a update broke it, because i didn't touch those configs anymore
Edit: okay, i just switched the nixpackages input in my flake to 22.95 and it didn't work.
so i now think it may be a Problem in my Config?

### Notify maintainers

am not too deep into git, so i couldn't find out where to find anyone, but it seems to be services.xserver.videoDrivers

### Metadata

sorry, i had to redact my username as it is also my full Name

<fullname>@nixos-Laptop-<firstname> /n/c/drivers (master)> nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.79, NixOS, 22.11 (Raccoon), 22.11.20221121.20fc948`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - channels(<fullname>): `""`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/203355
