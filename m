From: "loewenheim" <loewenheim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xorg.conf not being generated
Date: Thu, 12 Nov 2020 13:23:51 +0000
Message-ID: <103609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103609
X-GitHub-Login: loewenheim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
This is the xserver part of my system configuration:
```
services.xserver = {
    enable = true;
    videoDrivers = [ "modesetting" ];
    deviceSection = ''
      Option "DRI" "3"
    '';
    useGlamor = true;
    layout = "de,de";
    xkbVariant = "neo,";

    libinput.enable = true;
    libinput.disableWhileTyping = true;

    displayManager.lightdm = {
      enable = true;
      greeters.enso.enable = true;
      greeters.gtk = {
        enable = false;
        theme.name = "Adwaita-dark";
      };
    };

    desktopManager.xterm.enable = false;

    desktopManager.plasma5.enable = false;

    desktopManager.xfce = {
      enable = false;
      noDesktop = true;
      enableXfwm = false;
      thunarPlugins = with pkgs.xfce; [ thunar-archive-plugin ];
    };

    windowManager.i3 = {
      enable = true;
      package = pkgs.i3-gaps;
    };
  };
```
However, `/etc/X11` does not contain an `xorg.conf` file.
```shell
❯ lsd /etc/X11
drwxr-xr-x root root 4 KB Wed Nov 11 23:46:31 2020  xorg.conf.d
❯ lsd etc/X11/xorg.conf.d/
lrwxrwxrwx root root 44 B Wed Nov 11 23:46:31 2020  00-keyboard.conf ⇒ /etc/static/X11/xorg.conf.d/00-keyboard.conf
lrwxrwxrwx root root 41 B Wed Nov 11 23:46:31 2020  10-evdev.conf ⇒ /etc/static/X11/xorg.conf.d/10-evdev.conf
lrwxrwxrwx root root 44 B Wed Nov 11 23:46:31 2020  40-libinput.conf ⇒ /etc/static/X11/xorg.conf.d/40-libinput.conf
```

**To Reproduce**
I've no idea.

**Expected behavior**
As far as I know, `/etc/X11/xorg.conf` should be generated. In any case, the part of the xserver configuration that isn't in any of the other files must end up *somewhere*.

**Additional context**
Add any other context about the problem here.

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.76, NixOS, 20.09.20201110.896270d (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module: services.xserver
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/103609
