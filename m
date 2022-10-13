From: "jhol" <jhol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Introduce `dockerTools.buildNixShellImage`
Date: Thu, 13 Oct 2022 16:21:05 +0000
Message-ID: <172736.c1277873913@nixpkgs.nixlore.dev>
In-Reply-To: <172736@nixpkgs.nixlore.dev>
References: <172736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172736#issuecomment-1277873913
X-GitHub-Login: jhol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok I just tested this out. It's awesome -it works perfectly, and it's absolutely perfect for my needs. Namely: making a Docker image to provide the build environment for a firmware CI build job, that can also be used as development environment for developers who want to work inside the image on a local machine.

Here is my `flake.nix`:

```
{
  inputs = {
    nixpkgs.url = "github:infinisil/nixpkgs?ref=docker-nix-shell";
    utils.url = "github:numtide/flake-utils";
  };

  outputs = { self, nixpkgs, utils }:
    utils.lib.eachDefaultSystem (system:
      let
        pkgs = import nixpkgs { inherit system; };
        armCrossPkgs = pkgs.pkgsCross.arm-embedded;
      in {
        packages = rec {
          default = armCrossPkgs.stdenv.mkDerivation {
            nativeBuildInputs = [
              armCrossPkgs.buildPackages.gcc
              pkgs.coreutils
              pkgs.gnumake
              pkgs.python3
            ];
            name = "foo";
            version = "0.1.0";
            src = ./foo;
          };

          docker = pkgs.dockerTools.buildNixShellImage {
            tag = "latest";
            # Prevent the source from being bundled into the docker image
            drv = default.overrideAttrs (old: { src = null; });
          };
        };
      }
    );
}
```

```
 $ nix build '.#docker' && gzip -cd result | podman load
 $ podman run --rm -it -v $HOME:$HOME -u root -i foo-env:latest
```

Please can we have this merged in ASAP?
