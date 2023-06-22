From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ucx: enableCuda in an overlay causes infinite recursion
Date: Thu, 22 Jun 2023 14:00:06 +0000
Message-ID: <239182.c1602693210@nixpkgs.nixlore.dev>
In-Reply-To: <239182@nixpkgs.nixlore.dev>
References: <239182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239182#issuecomment-1602693210
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Will be updated as I continue to build them.

For packages which aren't available on `x86_64-linux`, should they be accessible through `cudaPackages` on that system?

- [x] `blender`
  - Built without errors: `/nix/store/klxbl8jk0b2wabn8q52qxqaljaf2s45c-blender-3.5.1`
- [x] `colmapWithCuda`
  - Built without errors: `/nix/store/xdy04l10k6y4qyz025iz039x6s5w9mpd-colmap-3.7`
- [x] `cudaPackages.cuda_compat`
  - Only available on `aarch64-linux`

    https://github.com/NixOS/nixpkgs/blob/437d2a8aac9e3b1f35eff77cd0bb03efca7afd96/pkgs/development/compilers/cudatoolkit/redist/manifests/redistrib_11.8.0.json#L38-L48
- [x] `cudaPackages.cutensor`
  - Built without error: `/nix/store/616xl2ldszxnlampg2jc8vxv0lm7ba6q-cudatoolkit-11.8-cutensor-1.5.0.3`
- [x] `cudaPackages.libcudla`
  - Only available on `aarch64-linux`
  
    https://github.com/NixOS/nixpkgs/blob/437d2a8aac9e3b1f35eff77cd0bb03efca7afd96/pkgs/development/compilers/cudatoolkit/redist/manifests/redistrib_11.8.0.json#L688-L698
- [x] `python3Packages.jax`
  - Built without errors: `/nix/store/spklzl860idj6awrsfdzznk3490afrbr-python3.10-jax-0.4.5`
- [x] `python3Packages.jaxlib`
  - Built without errors: `/nix/store/ym0sk71xlkhi0l3c7yqwj49ykwz5v7fc-python3.10-jaxlib-0.4.4`
- [x] `python3Packages.tensorflowWithCuda`
  - Built without errors: `/nix/store/zm00wmzzwazi5hvqhd357fpr9vi5f3jr-python3.10-tensorflow-gpu-2.11.1`
- [ ] `python3Packages.torch`
  - Perhaps it was built without using the static version of magma?
    - I do see the dynamic version is too large (+2GB) to be linked with the default code model (which should be small).
    - I'm trying a separate build of dynamic Magma with `"-DCMAKE_C_FLAGS=-mcmodel=medium" "-DCMAKE_CXX_FLAGS=-mcmodel=medium"` to see if that allows it to build.
- [ ] `python3Packages.torchvision`
- [x] `tts`
  - Built without errors: `/nix/store/29jmgl1rgmfcxmcfwgpfpzdq8kx0f38c-tts-0.14.0`

Flake reproducer (to be used with `nix flake check`):

```nix
{
  inputs.nixpkgs.url = "github:NixOS/nixpkgs/e5e5c5e2035f07dd73d0da1afe16a3ee22e35d6e";

  nixConfig = {
    extra-substituters = [
      "https://cantcache.me"
      "https://cuda-maintainers.cachix.org"
    ];
    extra-trusted-substituters = [
      "https://cantcache.me"
      "https://cuda-maintainers.cachix.org"
    ];
    extra-trusted-public-keys = [
      "cantcache.me:Y+FHAKfx7S0pBkBMKpNMQtGKpILAfhmqUSnr5oNwNMs="
      "cuda-maintainers.cachix.org-1:0dq3bujKpuEPMCX6U4WylrUDZ9JyUG0VpVZa7CNfq5E="
    ];
  };

  outputs = inputs: let
    system = "x86_64-linux";
    config = {
      allowUnfree = true;
      cudaSupport = true;
    };
    pkgs = import inputs.nixpkgs {inherit system config;};
  in {
    checks.${system} = inputs.self.packages.${system};
    packages.${system} = {
      inherit
        (pkgs)
        blender
        colmapWithCuda
        tts
        ;

      # Both cuda_compat and libcudla are only available on `aarch64-linux`.
      inherit
        (pkgs.cudaPackages)
        cutensor
        ;

      inherit
        (pkgs.python3Packages)
        jax
        jaxlib
        tensorflowWithCuda
        torch
        torchvision
        ;
    };
    formatter.${system} = pkgs.alejandra;
  };
}
```
