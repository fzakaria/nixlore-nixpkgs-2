From: "GrabbenD" <GrabbenD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [AMDGPU/Mesa] Wrong primary adapter with dual GPU setup?
Date: Fri, 28 Apr 2023 22:33:48 +0000
Message-ID: <228586.c1528160997@nixpkgs.nixlore.dev>
In-Reply-To: <228586@nixpkgs.nixlore.dev>
References: <228586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/228586#issuecomment-1528160997
X-GitHub-Login: GrabbenD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @GrabbenD I've updated Hyprland's Nixpkgs input, it should work again.

Thanks!
I was going to migrate to Flakes soon anyway but turns out I had to try it sooner than anticipated and your workaround worked as intended! Leaving this here in case someone needs it in the future:

```nix
# /etc/nixos/flake.nix
{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    
    hyprland = {
      url = "github:hyprwm/Hyprland";
      inputs.nixpkgs.follows = "nixpkgs"; # MESA/OpenGL HW workaround
    };
  };

  outputs = { self, nixpkgs, hyprland, ...}: {
    nixosConfigurations.unix = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";
      modules = [
        ./configuration.nix

        hyprland.nixosModules.default
        {
          programs.hyprland = {
            enable = true;
            xwayland = {
              enable = true;
              hidpi = false;
            };
          };
        }
      ];
    };
  };
}
```
(I couldn't find a simple way of doing it in Legacy Nix).

Also for reference, before successfully working around the issue with Flakes, I unplugged my second GPU which made my main GPU the primary display adapter but this didn't solve the issue.
