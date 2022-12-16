From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: option `qt5.platformTheme = "kde"` breaks several packages
Date: Fri, 16 Dec 2022 19:52:53 +0000
Message-ID: <206444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/206444
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bugQSystemTrayIcon::setVisible: No Icon set

the following applications are broken due to repeatedly logging `QSystemTrayIcon::setVisible: No Icon set`:
- kotatogram-desktop
- flameshot
- nheko (but only with a more complicated setup it seems)
- vlc media player

the following applicatons just SEGVAULT: 
- krita

### Steps To Reproduce
Steps to reproduce the behavior:
1. use the following minimal `configuration.nix`:
```nix
{config, pkgs, ...}:i
{
    imports = [ ./hardware-configuration.nix ];

    # bootloader TODO change this to fit your machine
    boot.loader.grub = {
        enable = true;
        device = "/dev/vda";
        useOSProber = true;
    };

    # networking
    networking.hostName = "nixos";
    networking.networkmanager.enable = true;

    # localization
    time.timeZone = "Europe/Berlin";
    i18n.defaultLocale = "en_US.UTF-8";
    console.keyMap = "us";

    # Xorg
    services.xserver = {
        enable = true;
        layout = "us";
        displayManager.sddm.enable = true;
        windowManager.i3.enable = true;
        # TODO try other wm's, i think i had the problem on hyprland with waybar a while ago too, but i gotta test this properly
        # desktopManagers i tried all clashed with platformTheme = "kde"
    };

    # user
    users.users.alice = {
        isNormalUser = true;
        extraGroups = [ "wheel" ];
        password = "123";
    };
    users.users.root.password = "123";

    # packages to test the bug
    environment.systemPackages = with pkgs; [
        # alternative tray
        trayer
        # don't work with tray running
        kotatogram-desktop
        flameshot
        nheko
        vlc
        # segvaults
        krita
    ];

    # qt the bug
    qt5 = {
        enable = true;
        platformTheme = "kde";
    };

    system.stateVersion = "22.11";
}
```
2. login into i3, i3bar should have a tray running by default
3. open xterm with `alt + enter`
4. try to run the problematic applications

you can also try the other tray application with `pkill i3bar; trayer`
you can also edit `qt5.platformTheme` to e.g `"gnome"` and see, that the applications work.

### Expected behavior
Applications launch normally. Tray works.

### Notify maintainers
@romildo @worldofpeace

---
GitHub: https://github.com/NixOS/nixpkgs/issues/206444
