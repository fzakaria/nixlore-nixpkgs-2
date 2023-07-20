From: "ogoid" <ogoid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cudaPackages: GPU-enabled tests
Date: Thu, 20 Jul 2023 00:50:05 +0000
Message-ID: <225912.c1642948391@nixpkgs.nixlore.dev>
In-Reply-To: <225912@nixpkgs.nixlore.dev>
References: <225912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225912#issuecomment-1642948391
X-GitHub-Login: ogoid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We should expect a "why don't you do it in a flake" response, among other things. Personally, I think it's very interesting to have everything set in nixpkgs and to benefit from its monorepo structure. Without it the effort gets sparse

Well... I created a NixOS module flake [here](https://github.com/ogoid/nixos-expose-cuda) anyway, but I also prefer this to be available from the main repo.

I also tried to do this from a normal/package flake by setting `nixConfig.extra-sandbox-paths`, which sort of works. However the paths in `/run/opengl-driver/*` are symbolic links, whose targets are not granted access by the nix daemon. As a result a manual entry to the final driver path inside nix store is also necessary:

```nix
{
  nixConfig = {
    extra-sandbox-paths = [
      "/dev/nvidia0"
      "/dev/nvidiactl"
      "/dev/nvidia-modeset"
      "/dev/nvidia-uvm"
      "/dev/nvidia-uvm-tools"
      
      "/run/opengl-driver"

      # build will fail without this:
      "/nix/store/fq7vp75q1f1yd5ypd0mxv1c935xl4j2b-nvidia-x11-535.54.03-6.1.38/"
    ];
  };

  inputs.nixpkgs.url = "github:nixos/nixpkgs/nixpkgs-unstable";

  outputs = { self, nixpkgs }:
  let
    system = "x86_64-linux";

    pkgs = import nixpkgs {
      inherit system;
      config.allowUnfree = true;
      config.cudaSupport = true;
    };

    pytorch = pkgs.python3.withPackages (p: [p.pytorch]);

    package = pkgs.stdenvNoCC.mkDerivation {
      name = "cuda-test";

      unpackPhase = "true";

      buildInputs = [ pytorch ];

      buildPhase = ''
      echo == torch check:
      python -c "import torch; print(torch.cuda.is_available())"
      
      echo
      echo == link check
      ls -l /run/opengl-driver/lib/libcuda.so

      echo
      echo == readlink will error if target is not accessible
      readlink -f /run/opengl-driver/lib/libcuda.so
      '';
    };

  in {
    packages.${system} = {
      default = package;
    };
  };
}
```

The sandbox doesn't include access to symlink targets due to any security/performance concerns, or is this a feature it should have?
