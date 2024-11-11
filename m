From: "ljubitje" <ljubitje@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: keepassxc: Auto-Type feature not available
Date: Mon, 11 Nov 2024 11:42:39 +0000
Message-ID: <94715.c2467972220@nixpkgs.nixlore.dev>
In-Reply-To: <94715@nixpkgs.nixlore.dev>
References: <94715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94715#issuecomment-2467972220
X-GitHub-Login: ljubitje
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This bug is ongoing with KeePassXC 2.7.9 on KDE Plasma 6.2.2.
No Auto-Type settings tab is shown and autotype does not work.
I think it is because of some Wayland limitation.

**I have found and tested 3 workarounds, as per [KeePassXC docs](https://github.com/keepassxreboot/keepassxc/blob/develop/docs/topics/AutoType.adoc).**
They all force the app to relay on X11 instead of Wayland.

Solution 1:  Start KeePassXC from terminal with `-platform xcb` flag.
Full command is simply: `keepassxc -platform xcb`

Solution 2: Install KeePassXC as a Flatpak. (How to enable Flatpaks is below the picture.)
Open (KDE Plasma) System Settings ->  Application Permissions -> Flatpak Permissions -> KeePassXC -> Advanced Permissions -> Sockets
Disable (untick) Wayland windowing system.
Click Apply and restart KeePassXC.

Solution 3: Install KeePassXC as a Flatpak. (How to enable Flatpaks is below the picture.)
Open (KDE Plasma) System Settings ->  Application Permissions -> Flatpak Permissions -> KeePassXC -> Advanced Permissions -> (on bottom) Environment -> Add New
Set Name exactly: `QT_QPA_PLATFORM`
Set Value exactly: `xcb`
Click Apply and restart KeePassXC.

Flatpak workarounds work on other distros also! I tested on Debian Bookworm.
If not on KDE Plasma, download and use Flatseal to set advanced Flatpak permissions on your system.

![KeePassXCWaylandWorkaroundSolutionFixFlatpak](https://github.com/user-attachments/assets/eb692e88-6290-4237-9828-98992cb2378b)

How to enable Flatpak on NixOS:
Simplest and reproducible way is to configure flake.nix as per https://github.com/gmodena/nix-flatpak:
```
{
  inputs = {
    # ...
    nix-flatpak.url = "github:gmodena/nix-flatpak"; # unstable branch. Use github:gmodena/nix-flatpak/?ref=<tag> to pin releases.
  };
  outputs = { nix-flatpak, ... }: {
    nixosConfigurations.<host> = nixpkgs.lib.nixosSystem {
      modules = [
        nix-flatpak.nixosModules.nix-flatpak
        ./configuration.nix
      ];
    };
  };
}
```
Then add this to your configuration.nix:
```
  # FLATPAK
  services.flatpak.enable = true;
  services.flatpak.update.onActivation = true; # updates flatpaks at nixos-rebuild
  services.flatpak.update.auto.enable = true;
  services.flatpak.update.auto.onCalendar = "7d";
  # PACKAGES
  services.flatpak.packages = [
    "org.keepassxc.KeePassXC"
    # here you can declare other flatpaks to install
  ];
```
Run nixos-rebuild switch, and you're done!

Extra: If you want a GUI package store, search for kde.Packages.discover and nix-software-center.
