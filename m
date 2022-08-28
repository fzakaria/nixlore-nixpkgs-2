From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kitty, discord and possibly more not rendering on x11 with dwm
Date: Sun, 28 Aug 2022 09:16:05 +0000
Message-ID: <188494.c1229413860@nixpkgs.nixlore.dev>
In-Reply-To: <188494@nixpkgs.nixlore.dev>
References: <188494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/188494#issuecomment-1229413860
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to reproduce it in a VM, but without success.

My `configuration.nix` was:
```nix
{config, pkgs, ...}: {
  users.users.root.initialPassword = "root";

  services.xserver.enable = true;
  services.xserver.windowManager.dwm.enable = true;
  environment.systemPackages = with pkgs; [kitty dmenu];

  boot.kernelPackages = pkgs.linuxPackages_5_19;

  documentation.nixos.enable = false;
  services.openssh.enable = true;
}
```
Then I run:
```sh
NIXOS_CONFIG=$PWD/configuration.nix nixos-rebuild build-vm --no-flake
./result/bin/run-nixos-vm
```
It might be that the behavior depends on graphics drivers or other setup. @con-f-use Are you able to reproduce it if you run your config in a VM? Does it happen, if you run the above config on your hardware? Maybe, you can use [specialisations](https://www.tweag.io/blog/2022-08-18-nixos-specialisations/) to easily test different configurations.
