From: "d4g" <d4g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Screensharing support in Wayland with Chromium/Chrome (tracking issue)
Date: Tue, 12 Jan 2021 16:33:17 +0000
Message-ID: <91218.c758777828@nixpkgs.nixlore.dev>
In-Reply-To: <91218@nixpkgs.nixlore.dev>
References: <91218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91218#issuecomment-758777828
X-GitHub-Login: d4g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@primeos if it works for you know, a working config would be nice.
I can't really get it to work.

Running unstable, chromium just tells me:
```
[30080:30080:0112/173510.029650:ERROR:base_capturer_pipewire.cc(517)] Failed to create a screen cast session: GDBus.Error:org.freedesktop.DBus.Error.ServiceUnknown: The name org.freedesktop.portal.Desktop was not provided by any .service files
[30080:30080:0112/173510.030252:ERROR:base_capturer_pipewire.cc(517)] Failed to create a screen cast session: GDBus.Error:org.freedesktop.DBus.Error.ServiceUnknown: The name org.freedesktop.portal.Desktop was not provided by any .service files
```

Chromium wrapper:
```
#!/bin/sh

dbus-update-activation-environment --systemd DISPLAY WAYLAND_DISPLAY SWAYSOCK DBUS_SESSION_BUS_ADDRESS
systemctl --user import-environment DISPLAY WAYLAND_DISPLAY SWAYSOCK DBUS_SESSION_BUS_ADDRESS

chromium --enable-features=UseOzonePlatform --ozone-platform=wayland
```

according configuration.nix:
```
  xdg.portal = { 
    enable = true;
    extraPortals = [ pkgs.xdg-desktop-portal-wlr ];
    gtkUsePortal = true;
  };  
  services.pipewire = { 
    enable = true;
  };  

    programs.sway = { 
      enable = true;
      wrapperFeatures = { 
        base = true;
        gtk = true;
      };  
      extraSessionCommands = 
      ''  
        export SDL_VIDEODRIVER=wayland
        export QT_QPA_PLATFORM=wayland
        export QT_WAYLAND_DISABLE_WINDOWDECORATION="1"
        export _JAVA_AWT_WM_NONREPARENTING=1
        export SUDO_ASKPASS="${pkgs.ksshaskpass}/bin/ksshaskpass"
        export SSH_ASKPASS="${pkgs.ksshaskpass}/bin/ksshaskpass"
        export XDG_SESSION_TYPE=wayland
        export XDG_CURRENT_DESKTOP=sway
      ''; 

```
