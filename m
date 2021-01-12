From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Screensharing support in Wayland with Chromium/Chrome (tracking issue)
Date: Tue, 12 Jan 2021 20:31:37 +0000
Message-ID: <91218.c758932142@nixpkgs.nixlore.dev>
In-Reply-To: <91218@nixpkgs.nixlore.dev>
References: <91218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91218#issuecomment-758932142
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@d4g your config LGTM but you might need `xdg-desktop-portal-gtk` in `xdg.portal.extraPortals`. In any case it looks like the assertion in `nixos/modules/config/xdg/portal.nix` isn't ideal:
```nix
      assertions = [
        { assertion = (cfg.gtkUsePortal -> cfg.extraPortals != []);
          message = "Setting xdg.portal.gtkUsePortal to true requires a portal implementation in xdg.portal.extraPortals such as xdg-desktop-portal-gtk or xdg-desktop-portal-kde.";
        }
      ];
```
Back when I tested this it was just our of curiosity / for fun so my config might not be very useful / ideal but here is the relevant stuff that is still in my `/etc/nixos/configuration.nix` (I hope that I didn't remove anything after testing):

configuration.nix
```nix
  # Screen sharing:
  xdg.portal = {
    enable = true;
    extraPortals = with pkgs; [ xdg-desktop-portal-wlr xdg-desktop-portal-gtk ];
    gtkUsePortal = true;
  };
  services.pipewire.enable = true;

  programs.sway = {
    enable = true;
    extraPackages = with pkgs; [
      # Shouldn't be relevant for screen sharing but just in case:
      xwayland
      qt5.qtwayland
      # ...
    ];
  extraSessionCommands = ''
    # Screen sharing
    export XDG_CURRENT_DESKTOP=sway
    export XDG_SESSION_TYPE=wayland
    # Other stuff that shouldn't be relevant for screen sharing:
    export SDL_VIDEODRIVER=wayland
    export QT_QPA_PLATFORM=wayland  # needs qt5.qtwayland in systemPackages
    export QT_WAYLAND_DISABLE_WINDOWDECORATION=1
    # Fix for some Java AWT applications (e.g. Android Studio),
    # use this if they aren't displayed properly:
    export _JAVA_AWT_WM_NONREPARENTING=1
    # Old:
    export XKB_DEFAULT_OPTIONS=caps:escape
  '';
```
Unfortunately I don't remember how I launched Chromium, but IIRC I only ran `systemctl --user import-environment` (since it was only for testing purposes) before.

I also gave it another quick try but it might be broken again. I get a slightly different error though:
```
[16941:16941:0112/210416.016999:ERROR:base_capturer_pipewire.cc(517)] Failed to create a screen cast session: GDBus.Error:org.freedesktop.DBus.Error.UnknownMethod: No such interface “org.freedesktop.portal.ScreenCast” on object at path /org/freedesktop/portal/desktop
[16941:16941:0112/210416.017176:ERROR:base_capturer_pipewire.cc(517)] Failed to create a screen cast session: GDBus.Error:org.freedesktop.DBus.Error.UnknownMethod: No such interface “org.freedesktop.portal.ScreenCast” on object at path /org/freedesktop/portal/desktop
[16976:17017:0112/210416.230554:ERROR:ssl_client_socket_impl.cc(960)] handshake failed; returned -1, SSL error code 1, net_error -218
[16976:17017:0112/210416.230658:ERROR:ssl_client_socket_impl.cc(960)] handshake failed; returned -1, SSL error code 1, net_error -218
[16941:16941:0112/210418.560731:ERROR:base_capturer_pipewire.cc(517)] Failed to create a screen cast session: GDBus.Error:org.freedesktop.DBus.Error.UnknownMethod: No such interface “org.freedesktop.portal.ScreenCast” on object at path /org/freedesktop/portal/desktop
[17023:13:0112/210418.591310:ERROR:client_native_pixmap_dmabuf.cc(252)] Failed to mmap dmabuf: Function not implemented (38)
```
In any case the `GDBus.Error:org.freedesktop.DBus.Error.ServiceUnknown` might be easy to resolve in case anyone is interested. Could be due to an upstream change in the `xdg-desktop-portal` package (that provides e.g. `share/dbus-1/interfaces/org.freedesktop.portal.ScreenCast.xml`) or due to a change in the Nixpkgs package/module.
