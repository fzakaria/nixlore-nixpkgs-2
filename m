From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torch: add descriptive messages when marked broken
Date: Mon, 18 Sep 2023 20:21:19 +0000
Message-ID: <255904.c1724311507@nixpkgs.nixlore.dev>
In-Reply-To: <255904@nixpkgs.nixlore.dev>
References: <255904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255904#issuecomment-1724311507
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I like that! Here's an example of how the latest works:

```console
$ nix build --impure .#python3Packages.torch
warning: Git tree '/home/connorbaker/nixpkgs' is dirty
error:
       … while evaluating the attribute 'drvPath'

         at /nix/store/g9wsfc0c72xfylz9mx6knjm4ji3n72nq-source/lib/customisation.nix:222:7:

          221|     in commonAttrs // {
          222|       drvPath = assert condition; drv.drvPath;
             |       ^
          223|       outPath = assert condition; drv.outPath;

       … while evaluating the attribute 'drvPath'

         at /nix/store/g9wsfc0c72xfylz9mx6knjm4ji3n72nq-source/lib/customisation.nix:222:7:

          221|     in commonAttrs // {
          222|       drvPath = assert condition; drv.drvPath;
             |       ^
          223|       outPath = assert condition; drv.outPath;

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: Package ‘python3.10-torch-2.0.1’ in /nix/store/g9wsfc0c72xfylz9mx6knjm4ji3n72nq-source/pkgs/development/python-modules/torch/default.nix:449 is marked as broken, refusing to evaluate.

       a) To temporarily allow broken packages, you can use an environment variable
          for a single invocation of the nix tools.

            $ export NIXPKGS_ALLOW_BROKEN=1

        Note: For `nix shell`, `nix build`, `nix develop` or any other Nix 2.4+
        (Flake) command, `--impure` must be passed in order to read this
        environment variable.

       b) For `nixos-rebuild` you can set
         { nixpkgs.config.allowBroken = true; }
       in configuration.nix to override this.

       c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
         { allowBroken = true; }
       to ~/.config/nixpkgs/config.nix.
```

What a surprise! What could have gone wrong?

```console
$ nix eval --impure .#python3Packages.torch.brokenConditions
warning: Git tree '/home/connorbaker/nixpkgs' is dirty
{ "CUDA and ROCm are not mutually exclusive" = false; "CUDA is not targeting Linux" = false; "MPI cudatoolkit does not match cudaPackages.cudatoolkit" = false; "Magma cudaPackages does not match cudaPackages" = true; "Unsupported CUDA version" = false; }
```

Oh ;)

```nix
magma-cuda-static = magma-cuda.override {
  static = true;
  cudaPackages = cudaPackages_12;
};
```
