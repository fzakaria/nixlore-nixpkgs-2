From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cudaPackages: cannot use `override` on packages
Date: Mon, 21 Aug 2023 14:25:32 +0000
Message-ID: <250549.c1686436450@nixpkgs.nixlore.dev>
In-Reply-To: <250549@nixpkgs.nixlore.dev>
References: <250549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/250549#issuecomment-1686436450
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reproducer:

```nix
{
  inputs = {
    flake-parts = {
      inputs.nixpkgs-lib.follows = "nixpkgs";
      url = "github:hercules-ci/flake-parts";
    };
    nixpkgs.url = "github:NixOS/nixpkgs/75bf5553fa9ceafb775c7f6d438a8154cdb0cf5a";
    nixpkgs-lib.url = "github:nix-community/nixpkgs.lib";
  };

  nixConfig = {
    extra-substituters = ["https://cuda-maintainers.cachix.org"];
    extra-trusted-substituters = ["https://cuda-maintainers.cachix.org"];
    extra-trusted-public-keys = ["cuda-maintainers.cachix.org-1:0dq3bujKpuEPMCX6U4WylrUDZ9JyUG0VpVZa7CNfq5E="];
  };

  outputs = inputs:
    inputs.flake-parts.lib.mkFlake {inherit inputs;} {
      systems = ["x86_64-linux"];
      perSystem = {
        config,
        pkgs,
        system,
        ...
      }: {
        _module.args.pkgs = import inputs.nixpkgs {
          inherit system;
          overlays = [(_: prev: {cudaPackages = prev.cudaPackages_11_8;})];
          config = {
            allowUnfree = true;
            cudaCompatabilities = ["8.9"];
            cudaForwardCompat = false;
            cudaSupport = true;
          };
        };
        formatter = pkgs.alejandra;
        packages = {
          works = pkgs.cudaPackages.libcublas;
          broken = pkgs.cudaPackages.libcublas.override {};
        };
      };
    };
}
```

`nix flake show` errors with:

```log
warning: Git tree '/home/connorbaker/serges-question-about-overrides' is dirty
git+file:///home/connorbaker/serges-question-about-overrides
├───formatter
│   └───x86_64-linux: package 'alejandra-3.0.0'
└───packages
    └───x86_64-linux
error:
       … while evaluating the attribute 'optionalValue.value'

         at /nix/store/50c47alabnsps8kfqj3icy3g84xyrvil-source/lib/modules.nix:847:5:

          846|
          847|     optionalValue =
             |     ^
          848|       if isDefined then { value = mergedValue; }

       … while evaluating a branch condition

         at /nix/store/50c47alabnsps8kfqj3icy3g84xyrvil-source/lib/modules.nix:848:7:

          847|     optionalValue =
          848|       if isDefined then { value = mergedValue; }
             |       ^
          849|       else {};

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: attribute 'override' missing

       at /nix/store/r1ihb2zrcls83rad21085k2b7zbnizsj-source/flake.nix:39:20:

           38|           works = pkgs.cudaPackages.libcublas;
           39|           broken = pkgs.cudaPackages.libcublas.override {};
             |                    ^
           40|         };
```
