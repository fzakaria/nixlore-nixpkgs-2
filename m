From: "vlinkz" <vlinkz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] calamares: fix calamares modules, add nixos modules, and add new iso
Date: Thu, 03 Mar 2022 02:36:32 +0000
Message-ID: <161788.rc818265870@nixpkgs.nixlore.dev>
In-Reply-To: <161788.rc815825292@nixpkgs.nixlore.dev>
References: <161788@nixpkgs.nixlore.dev> <161788.rc815825292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161788#discussion_r818265870
X-GitHub-Login: vlinkz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/cd-dvd/installation-cd-graphical-calamares-base.nix b/nixos/modules/installer/cd-dvd/installation-cd-graphical-calamares-base.nix
> @@ -0,0 +1,66 @@
> [...]
> +    });
> +  '';
> +
> +  services.xserver.enable = true;
> +
> +  # Provide networkmanager for easy wireless configuration.
> +  networking.networkmanager.enable = true;
> +  networking.wireless.enable = mkForce false;

I removed this file entirely, but in [installation-cd-graphical-base.nix](https://github.com/vlinkz/nixpkgs/blob/df0d9e6da95b3768eadfa826b44db92610039c31/nixos/modules/installer/cd-dvd/installation-cd-graphical-base.nix#L29), `mkForce` is required to avoid the following error:
```
error: The option `networking.wireless.enable' has conflicting definition values:
       - In `nixpkgs/nixos/modules/profiles/installation-device.nix': true
       - In `nixpkgs/nixos/modules/installer/cd-dvd/installation-cd-graphical-base.nix': false
```
