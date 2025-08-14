From: "afreakk" <afreakk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Flatpak apps can't launch the default browser
Date: Thu, 14 Aug 2025 12:23:51 +0000
Message-ID: <189851.c3188267003@nixpkgs.nixlore.dev>
In-Reply-To: <189851@nixpkgs.nixlore.dev>
References: <189851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189851#issuecomment-3188267003
X-GitHub-Login: afreakk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For me (xfce+i3) services.xserver.windowManager.i3.updateSessionEnvironment was not enough and I needed to add delay this way:
> 
>     systemd.user.services."wait-for-full-path" = {
>       description = "wait for systemd units to have full PATH";
>       wantedBy = [ "xdg-desktop-portal.service" ];
>       before = [ "xdg-desktop-portal.service" ];
>       path = with pkgs; [ systemd coreutils gnugrep ];
>       script = ''
>         ispresent () {
>           systemctl --user show-environment | grep -E '^PATH=.*/.nix-profile/bin'
>         }
>         while ! ispresent; do
>           sleep 0.1;
>         done
>       '';
>       serviceConfig = {
>         Type = "oneshot";
>         TimeoutStartSec = "60";
>       };
>     };
> This waits for ~/.nix-profile/bin to appear in PATH

When I added it to `services.xserver.displayManager.sessionCommands` like mentioned here https://github.com/NixOS/nixpkgs/issues/174099#issuecomment-1201697954 :
```
          services.xserver.displayManager.sessionCommands = ''
            # this is needed for gnome-keyring to work properly
            ${lib.getBin pkgs.dbus}/bin/dbus-update-activation-environment --systemd --all

            # this is needed for xdg-desktop-portal to work
            # if the needed variables are added here: https://github.com/NixOS/nixpkgs/blob/a88351569f8d9f2c2d2e53d7147355f4dc3ba4e3/nixos/modules/services/x11/display-managers/default.nix#L241 we can remove the below line
            systemctl --user import-environment PATH DISPLAY XAUTHORITY DESKTOP_SESSION XDG_CONFIG_DIRS XDG_DATA_DIRS XDG_RUNTIME_DIR XDG_SESSION_ID DBUS_SESSION_BUS_ADDRESS || true
          '';

```

I didnt need the delay either for xdg-portal to work.
The dbus-update command also fixed my gnome-keyring issues which ive had the last half year, so that was nice.

Maybe the xdg-portal required env-variables should be added to importedVariables ?https://github.com/NixOS/nixpkgs/blob/a88351569f8d9f2c2d2e53d7147355f4dc3ba4e3/nixos/modules/services/x11/display-managers/default.nix#L241
