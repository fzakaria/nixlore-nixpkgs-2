From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cross-compiling Nix to aarch64-darwin fails with infinite recursion
Date: Wed, 30 Oct 2024 20:14:56 +0000
Message-ID: <126829.c2448279056@nixpkgs.nixlore.dev>
In-Reply-To: <126829@nixpkgs.nixlore.dev>
References: <126829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126829#issuecomment-2448279056
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#346043 only fixes the infinite recursion aspect, there are still many packages which cannot compile, which means this issue isn't really fully resolved as proper cross-compiling support from `*` to `*-darwin` isn't fully here yet.

While I agree it's a tough problem to solve, projects like https://github.com/tpoechtrager/osxcross prove that it *is* possible, and I think it'd be awesome for Nixpkgs to have support too. It'd be pretty much all wins and no losses, of course with the exception of the initial hurdle to overcome.

### EDIT
An example to see what I mean (pinned to current staging-next):

```console
$ nix build --impure --expr '(import (builtins.getFlake "github:NixOS/nixpkgs?rev=6968567d601da88ff67834173c9384f7a7be3d3d") { localSystem = "x86_64-linux"; crossSystem = "x86_64-darwin"; }).hello'
```
```log
       error: Package ‘x86_64-apple-darwin-cctools-1010.6’ in /nix/store/j04fgl16av0c30xz5sw0nipi6m16xxjb-source/pkgs/by-name/cc/cctools/package.nix:167 is not available on the requested hostPlatform:
         hostPlatform.config = "x86_64-unknown-linux-gnu"
         package.meta.platforms = [
           "x86_64-darwin"
           "i686-darwin"
           "aarch64-darwin"
           "armv7a-darwin"
         ]
         package.meta.badPlatforms = [ ]
       , refusing to evaluate.

       a) To temporarily allow packages that are unsupported for this system, you can use an environment variable
          for a single invocation of the nix tools.

            $ export NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM=1

          Note: When using `nix shell`, `nix build`, `nix develop`, etc with a flake,
                then pass `--impure` in order to allow use of environment variables.

       b) For `nixos-rebuild` you can set
         { nixpkgs.config.allowUnsupportedSystem = true; }
       in configuration.nix to override this.

       c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
         { allowUnsupportedSystem = true; }
       to ~/.config/nixpkgs/config.nix.
```
