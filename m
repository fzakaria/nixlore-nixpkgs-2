From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox-wayland: fix ScreenCast #106812
Date: Wed, 16 Dec 2020 18:46:52 +0000
Message-ID: <106815.c746811949@nixpkgs.nixlore.dev>
In-Reply-To: <106815@nixpkgs.nixlore.dev>
References: <106815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106815#issuecomment-746811949
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, it worked on FF82, then broke with FF83.

> nixpkgs master 3bc15cbb5524a5607c842a7a1acc494e5729f697

```
❯ pipewire --version
pipewire
Compiled with libpipewire 0.3.18
Linked with libpipewire 0.3.18
```

I install firefox via home-manager like so:

```
{ pkgs, ... }:
{
  # still required  by thunderbird
  home.sessionVariables = {
    MOZ_ENABLE_WAYLAND = 1;
    MOZ_USE_XINPUT2 = 1;
    GTK_USE_PORTAL = 1;
  };

  programs.firefox = {
    enable = true;
    package = pkgs.wrapFirefox pkgs.firefox-unwrapped {
      forceWayland = true;
      extraPolicies = {
        ExtensionSettings = {};
      };
    };
  };
}
```

I have enabled the required XDG portals and pipewire:

```
  services.pipewire.enable = true;

  xdg = {
    portal = {
      enable = true;
      extraPortals = with pkgs; [
        xdg-desktop-portal-wlr
        xdg-desktop-portal-gtk
      ];
      gtkUsePortal = true;
    };
  };
```

And pipewire is up and running:

```
❯ systemctl --user status pipewire
● pipewire.service - Multimedia Service
     Loaded: loaded (/nix/store/pxq67bbgpksq4h2vh4wh7ric9mr5lria-pipewire-0.3.18/share/systemd/user/pipewire.service; linked-runtime; vendor preset: enabled)
    Drop-In: /nix/store/y3ccnvf96932j60gpdqg6zvsdpqln25k-user-units/pipewire.service.d
             └─overrides.conf
     Active: active (running) since Wed 2020-12-16 18:47:37 CET; 58min ago
TriggeredBy: ● pipewire.socket
   Main PID: 3285 (pipewire)
      Tasks: 4 (limit: 4915)
     Memory: 3.0M
        CPU: 19ms
     CGroup: /user.slice/user-1000.slice/user@1000.service/app.slice/pipewire.service
             ├─3285 /nix/store/pxq67bbgpksq4h2vh4wh7ric9mr5lria-pipewire-0.3.18/bin/pipewire
             └─3293 /nix/store/pxq67bbgpksq4h2vh4wh7ric9mr5lria-pipewire-0.3.18/bin/pipewire-media-session

Dez 16 18:47:37 gaia systemd[2135]: Started Multimedia Service.
```
