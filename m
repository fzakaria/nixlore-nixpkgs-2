From: "RyanGibb" <RyanGibb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 4: No HDMI console output after upgrade from 21.11 ceaca998029
Date: Thu, 02 Mar 2023 16:16:19 +0000
Message-ID: <179701.c1452141335@nixpkgs.nixlore.dev>
In-Reply-To: <179701@nixpkgs.nixlore.dev>
References: <179701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179701#issuecomment-1452141335
X-GitHub-Login: RyanGibb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It couldn't be because it needs to run as sudo could it? I ran into that as described here: https://github.com/NixOS/nix/issues/1572#issuecomment-1307986633.

Also, it's worth testing the connectivity as described [here](https://nixos.org/manual/nix/stable/advanced-topics/distributed-builds.html) with:
```
nix store ping --store 'ssh-ng://builder@localhost aarch64-linux /etc/nix/builder_ed25519 4 - - - c3NoLWVkMjU1MTkgQUFBQUMzTnphQzFsWkRJMU5URTVBQUFBSUpCV2N4Yi9CbGFxdDFhdU90RStGOFFVV3JVb3RpQzVxQkorVXVFV2RWQ2Igcm9vdEBuaXhvcwo='
```

Otherwise I'm not too sure how to debug this with the old CLI. I know with the [new CLI](https://nixos.org/manual/nix/stable/command-ref/new-cli/nix.html) that you can use `nix build --max-jobs 0` to force a build on the remote only (`max-jobs` referring to local jobs). Maybe try the following [flake](https://www.tweag.io/blog/2020-05-25-flakes/):
```
$ mkdir sd-image-flake
$ cd sd-image-flake
$ echo '{
  outputs = { self, nixpkgs, ... }: {

    nixosConfigurations.sd-image =
      nixpkgs.lib.nixosSystem {
        system = null;
        pkgs = null;
        modules =
          [
            "${nixpkgs}/nixos/modules/installer/sd-card/sd-image-aarch64.nix"
            ({ config, pkgs, ... }: {
              networking.hostName = "sd-image";
              nixpkgs.hostPlatform.system = "aarch64-linux";
              system.stateVersion = "22.11";
              boot.kernelPackages = pkgs.linuxKernel.packages.linux_rpi4;
            })
          ];
        };
  };
}' > flake.nix
$ nix build .#nixosConfigurations.sd-image.config.system.build.toplevel --max-jobs 0 --builders 'ssh-ng://builder@localhost aarch64-linux /etc/nix/builder_ed25519 4 - - - c3NoLWVkMjU1MTkgQUFBQUMzTnphQzFsWkRJMU5URTVBQUFBSUpCV2N4Yi9CbGFxdDFhdU90RStGOFFVV3JVb3RpQzVxQkorVXVFV2RWQ2Igcm9vdEBuaXhvcwo='
```

And add `-vvvv` to `nix build` for verbose debugging if this doesn't work.
