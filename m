From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: COSMIC Desktop Environment
Date: Wed, 21 May 2025 14:58:30 +0000
Message-ID: <259641.c2898279541@nixpkgs.nixlore.dev>
In-Reply-To: <259641@nixpkgs.nixlore.dev>
References: <259641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259641#issuecomment-2898279541
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> after run following command it works:
> 
> ```
> dbus-update-activation-environment --systemd WAYLAND_DISPLAY
> ```

This was an issue with Hyprland too, fixed by the compositor explicitly importing those environment variables into dbus and systemd environment.

See https://github.com/hyprwm/Hyprland/blob/eb3b38d40baca5c05ddbc1507b3d3f02a0ccb164/src/Compositor.cpp#L753

We can do it from the Nix side as well.

See the implementation in Hyprland module.
https://github.com/NixOS/nixpkgs/blob/72841a4a8761d1aed92ef6169a636872c986c76d/nixos/modules/programs/wayland/hyprland.nix#L92-L96

A more hassle free and preferrable way of doing it would be integrating UWSM to launch the DE/Compositor. `services.uwsm.enable` https://github.com/NixOS/nixpkgs/blob/72841a4a8761d1aed92ef6169a636872c986c76d/nixos/modules/programs/wayland/hyprland.nix#L100-L108

USWM automatically imports these variables and manages systemd and xdg sessions.
