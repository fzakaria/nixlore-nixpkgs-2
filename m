From: "karthanistyr" <karthanistyr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cross compiling rustc-1.60.0 fails (build on x86_64, target aarch64, QEMU)
Date: Wed, 03 Aug 2022 12:17:10 +0000
Message-ID: <183956.c1203873005@nixpkgs.nixlore.dev>
In-Reply-To: <183956@nixpkgs.nixlore.dev>
References: <183956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/183956#issuecomment-1203873005
X-GitHub-Login: karthanistyr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For reference, here's `flake.nix` now
```
{
  inputs.nixpkgs.url = "nixpkgs/nixos-22.05";
  outputs = { self, nixpkgs }: rec {
    nixosConfigurations.rpi2 = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";
      modules = [
        "${nixpkgs}/nixos/modules/installer/sd-card/sd-image-aarch64.nix"
        {
          nixpkgs.config.allowUnsupportedSystem = true;
          nixpkgs.crossSystem.system = "aarch64-linux";
          # ... extra configs as above
        }
      ];
    };
    images.rpi2 = nixosConfigurations.rpi2.config.system.build.sdImage;
  };
}
```
and `/etc/nix/nix.conf` with qemu emulation disabled:
```
[...]
#extra-platforms = aarch64-linux arm-linux
```
