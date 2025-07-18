From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 5 support
Date: Fri, 18 Jul 2025 08:40:44 +0000
Message-ID: <260754.c3088546301@nixpkgs.nixlore.dev>
In-Reply-To: <260754@nixpkgs.nixlore.dev>
References: <260754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/260754#issuecomment-3088546301
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well flake can simply import the `configuration.nix`, for instance by replacing the example in the doc:
```
      imports = with nixos-raspberrypi.nixosModules; [
        raspberry-pi-5.base
        raspberry-pi-5.display-vc4
        raspberry-pi-5.bluetooth
      ];
```
with
```
      imports = with nixos-raspberrypi.nixosModules; [
        raspberry-pi-5.base
        raspberry-pi-5.display-vc4
        raspberry-pi-5.bluetooth
        ./configuration.nix # <--- this line matters
      ];
```
and after the first installation (that sets the hostname, which helps flake to know which derivation to choose from, so make sure to have both `nixosConfigurations.yourhostname` and `networking.hostName = "yourhostname";`), you can just run `sudo nixos-rebuild switch` and only edit `configuration.nix` like in a non-flake system.

EDIT: and I don't know if burning the final system on an sd card is supported… you can definitely burn the installation image, but then you run with the installer and I'm not sure how easy it is to switch back to a non-installer image…
