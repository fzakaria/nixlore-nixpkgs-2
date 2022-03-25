From: "cyclic-pentane" <cyclic-pentane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pipewire: unbreak mixed Pulse/Pipewire setups
Date: Fri, 25 Mar 2022 22:42:55 +0000
Message-ID: <165231.c1079495246@nixpkgs.nixlore.dev>
In-Reply-To: <165231@nixpkgs.nixlore.dev>
References: <165231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165231#issuecomment-1079495246
X-GitHub-Login: cyclic-pentane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The latest commit gives me an error message:
```
error: The option `environment.etc.wireplumber/main.lua.d/80-nixos.lua.source' is used but not defined.
(use '--show-trace' to show detailed location information)
```

My config:
``` 
  disabledModules = [
    "services/desktops/pipewire/pipewire.nix"
    "services/desktops/pipewire/wireplumber.nix"
    "services/desktops/pipewire/pipewire-media-session.nix"
  ];

  imports = [
    "${the-unplumbening}/nixos/modules/services/desktops/pipewire/pipewire.nix"
    "${the-unplumbening}/nixos/modules/services/desktops/pipewire/wireplumber.nix"
    "${the-unplumbening}/nixos/modules/services/desktops/pipewire/pipewire-media-session.nix"
  ];


  # Enable sound.
  sound.enable = true;
  hardware.pulseaudio.enable = false;

  services.pipewire = {
    enable = true;
    alsa.enable = true;
    pulse.enable = true;
  };

```
