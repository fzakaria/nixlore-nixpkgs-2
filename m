From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] treewide: remove some libglade dependents
Date: Wed, 26 Jan 2022 13:58:35 +0000
Message-ID: <155061.c1022221965@nixpkgs.nixlore.dev>
In-Reply-To: <155061@nixpkgs.nixlore.dev>
References: <155061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155061#issuecomment-1022221965
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @NixOS/darwin-maintainers Eval appears to fail on `aarch64-darwin`. At first I thought it was a flaky CI, but same thing on the second try. No specific error message from what I can tell. Any ideas?

I get the following failure. There’s still a reference to `gfm` in `top-level/all-packages.nix`.

    error: getting status of '/Users/reckenrode/.cache/nixpkgs-review/pr-155061/nixpkgs/pkgs/applications/science/math/gfm': No such file or directory

       … while evaluating 'makeOverridable'

       at /Users/reckenrode/.cache/nixpkgs-review/pr-155061/nixpkgs/lib/customisation.nix:67:24:

           66|   */
           67|   makeOverridable = f: origArgs:
             |                        ^
           68|     let

       … from call site

       at /Users/reckenrode/.cache/nixpkgs-review/pr-155061/nixpkgs/lib/customisation.nix:121:8:

          120|       auto = builtins.intersectAttrs (lib.functionArgs f) autoArgs;
          121|     in makeOverridable f (auto // args);
             |        ^
          122|

       … while evaluating 'callPackageWith'

       at /Users/reckenrode/.cache/nixpkgs-review/pr-155061/nixpkgs/lib/customisation.nix:117:35:

          116|   */
          117|   callPackageWith = autoArgs: fn: args:
             |                                   ^
          118|     let

       … from call site

       at /Users/reckenrode/.cache/nixpkgs-review/pr-155061/nixpkgs/pkgs/top-level/all-packages.nix:16860:9:

        16859|
        16860|   gfm = callPackage ../applications/science/math/gfm { };
             |         ^
        16861|
    https://github.com/NixOS/nixpkgs/pull/155061 failed to build
