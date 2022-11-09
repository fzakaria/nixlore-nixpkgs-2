From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] singularity: fix defaultPath and reflect upstream changes
Date: Wed, 09 Nov 2022 13:38:42 +0000
Message-ID: <158486.c1308776620@nixpkgs.nixlore.dev>
In-Reply-To: <158486@nixpkgs.nixlore.dev>
References: <158486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158486#issuecomment-1308776620
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SomeoneSerge To cache the default overriden `singularity` and `apptainer` by `singularity.nix` to Hydra, we could do it in `all-packages.nix` automatically

```Nix
{
  __singularity-overriden-default = (import ../../nixos/lib/eval-config.nix {
    modules = lib.singleton (
      { config, lib, pkgs, ... }:
      {
        programs.singularity = {
          enable = true;
          package = pkgs.singularity; # Change to `pkgs.apptainer` for Apptainer
        };
      }
    );
    inherit (stdenv) system;
    inherit pkgs;
  }).config.programs.singularity.packageOverriden;
}
```

or manually

```Nix
{
  __singularity-overriden-default = singularity.override {
    enableSuid = true;
    starterSuidPath = "/run/wrappers/bin/singularity-suid"; # Change to `apptainer-suid` for Apptainer
    enableFakeroot = true;
  };
}
```

The difference is that the latter exposes the default values and implementation details of the `singularity.nix` module.

I would also change the `apptainer.conf` directory to `/etc/apptainer` in future PR to make the configuration changeable without rebuilding Apptainer (same things applied to SingularityCE), so there would also be `externalConfigDir` to sync between `all-packages.nix` and `singularity.nix`.
