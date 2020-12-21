From: "calbrecht" <calbrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox-wayland: fix ScreenCast #106812
Date: Mon, 21 Dec 2020 08:30:20 +0000
Message-ID: <106815.c748843394@nixpkgs.nixlore.dev>
In-Reply-To: <106815@nixpkgs.nixlore.dev>
References: <106815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106815#issuecomment-748843394
X-GitHub-Login: calbrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Am I missing something or does this perhaps depend on something in unstable or nixpkgs-wayland?

For an overview, how this all started out, see [calbrecht/nixpkgs-overlays](https://github.com/calbrecht/nixpkgs-overlays)

On my current system, i do have the following
```nix
{
  xdg.portal.enable = true;
  xdg.portal.extraPortals = [ pkgs.xdg-desktop-portal-gtk pkgs.xdg-desktop-portal-wlr ];
  xdg.portal.gtkUsePortal = true;

  users.extraUsers.me.extraGroups = [ "video" "sway" ];

  environment.interactiveShellInit = ''
    if test `tty` = /dev/tty1; then
       exec sway
    fi
  '';

  environment.sessionVariables = {
     MOZ_ENABLE_WAYLAND = "1";
     XDG_CURRENT_DESKTOP = "sway"; # https://github.com/emersion/xdg-desktop-portal-wlr/issues/20
     XDG_SESSION_TYPE = "wayland"; # https://github.com/emersion/xdg-desktop-portal-wlr/pull/11
  };

  programs.sway = with pkgs; with lib; {
    enable = true;
    extraSessionCommands = concatStringsSep "\n"
      (mapAttrsToList (k: v: ''export ${k}="${v}"'')
      environment.sessionVariables) + '''';
  };

  services.pipewire.enable = true;

  user.services.pipewire.environment.PIPEWIRE_DEBUG = "4";

  # unsure if this is needed, i use it to add the -l TRACE flag
  user.services.xdg-desktop-portal-wlr = {
    enable = true;
    description = "Portal service (wlroots implementation)";
    requires = [ "pipewire.service" ];
    serviceConfig = {
      Type = "dbus";
      BusName = "org.freedesktop.impl.portal.desktop.wlr";
      # Override for trace
      ExecStart = [ "" "${pkgs.xdg-desktop-portal-wlr}/libexec/xdg-desktop-portal-wlr -l TRACE" ];
      Restart = "on-failure";
    };
  };

  nixpkgs.overlays = [ (import ~/nixpkgs-overlays/nixpkgs-wayland/default.nix) ];
}
```
