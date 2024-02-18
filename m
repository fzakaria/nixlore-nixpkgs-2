From: "abmantis" <abmantis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [AMDGPU/Mesa] Wrong primary adapter with dual GPU setup?
Date: Sun, 18 Feb 2024 01:17:51 +0000
Message-ID: <228586.c1950703999@nixpkgs.nixlore.dev>
In-Reply-To: <228586@nixpkgs.nixlore.dev>
References: <228586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/228586#issuecomment-1950703999
X-GitHub-Login: abmantis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My workaround:
```nix
  nixpkgs.overlays = [
    (final: prev:
      {
        hyprland = inputs.hyprland.packages.${pkgs.system}.hyprland;
        wlroots-hyprland = inputs.hyprland.packages.${pkgs.system}.wlroots-hyprland;
        wlroots = inputs.nixpkgs_unstable.legacyPackages.${pkgs.system}.wlroots;
      })
    (final: prev: {
      wlroots = prev.wlroots.override {
        xwayland = prev.xwayland;
        mesa = pkgs.mesa;
      };
    })
    (final: prev: {
      wlroots = prev.wlroots.overrideAttrs (old: {
        nativeBuildInputs = old.nativeBuildInputs ++
          [ inputs.nixpkgs_unstable.legacyPackages.${pkgs.system}.libdrm ];
      });
    })
    (final: prev: {
      wlroots-hyprland = prev.wlroots-hyprland.override { wlroots = prev.wlroots; };
    })
    (final: prev: {
      hyprland = prev.hyprland.override {
        mesa = pkgs.mesa;
        wlroots = prev.wlroots-hyprland;
      };
    })
```
