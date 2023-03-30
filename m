From: "foolnotion" <foolnotion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: gcc-12 on armv7l
Date: Thu, 30 Mar 2023 11:32:24 +0000
Message-ID: <223902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/223902
X-GitHub-Login: foolnotion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. Try to create a cross-compilation dev shell:
```nix
{
  description = "dev env";

  inputs = {
    flake-utils.url = "github:numtide/flake-utils";
    nixpkgs.url = "github:nixos/nixpkgs/staging-next";
  };

  outputs = { self, flake-utils, nixpkgs }:
    flake-utils.lib.eachDefaultSystem (system:
      let
        pkgs = import nixpkgs {
          inherit system;
        };

        crossPkgs = import nixpkgs {
          localSystem = "${system}";
          crossSystem = { 
            config = "armv7l-linux";
          };
        };

      in rec {
        devShells.default = pkgs.mkShell {
          name = "testenv";

          nativeBuildInputs = with pkgs; [ gcc-arm-embedded ];

          buildInputs = with crossPkgs; [
            SDL
            SDL_gfx
            SDL_image
            SDL_ttf
            alsa-lib
            bzip2
            openssl
            freetype
            jsoncpp
            libfreefare
            libjpeg
            libnfc
            libpng
            opencv
            paho-mqtt-c
            ts
            zlib
          ];
        };
      });
}

```

### Build log

[gist link](https://gist.github.com/foolnotion/b856e3a7f9866c0725078da9771a8fae)

### Nix log

[gist link](https://gist.github.com/foolnotion/f4b82e47a3943efb29edb3b0ab71b42b)


### Additional context

Trying to build a basic dev env for arm. Local system is x86-64-linux

Possibly related: https://github.com/NixOS/nixpkgs/issues/33403

### Notify maintainers

Not sure who needs to be notified here.

### Metadata

N/A since using flakes.

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.2.8, NixOS, 23.05 (Stoat), 23.05.20230328.402cc36`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/223902
