From: "maddiemort" <maddiemort@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `zola` fails to build due to a hash mismatch on latest nixpkgs unstable
Date: Sat, 24 Jul 2021 12:22:19 +0000
Message-ID: <131328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/131328
X-GitHub-Login: maddiemort
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

`zola` (zola-unstable-2021-07-10) fails to build using this flake, which points to `nixpkgs-unstable`:

Flake
```nix
{
  description = "...";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs =
    { nixpkgs
    , flake-utils
    , ...
    } @ inputs:
    let
      inherit (flake-utils.lib) eachSystem;
      supportedSystems = [ "x86_64-linux" ];
    in
    eachSystem supportedSystems (system:
    let
      pkgs = import nixpkgs {
        inherit system;
        overlays = [ ];
      };

      inherit (pkgs) mkShell;
    in
    {
      devShell = mkShell {
        buildInputs = with pkgs; [
          zola
        ];
      };
    });
}
```
With this error:

Error
```console
error: hash mismatch in fixed-output derivation '/nix/store/zn7jq8nmm6bwz87wfvhs635fss6d422w-zola-unstable-2021-07-10-vendor.tar.gz.drv':
         specified: sha256-mOO39LK7lQ5IxwMgfJpNwX/H5MZ3qKqfeDmnY8zXOx4=
            got:    sha256-TdjMGcyMJBEQzhRgkz458p8JA1QcSs0/YPOhNyATsLc=
error: 1 dependencies of derivation '/nix/store/i9bjl4f6c0h5wf7xmabj93v053mn58i5-zola-unstable-2021-07-10.drv' failed to build
error: 1 dependencies of derivation '/nix/store/fii0agcgwgp56qsfinyabwb7i694p01n-nix-shell-env.drv' failed to build
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. Put the flake provided above into a folder
2. Run `nix develop`

### Expected behavior
`zola` succeeds in building.

### Notify maintainers
@dali99 @dywedir @0x4A6F

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.13.3, NixOS, 21.11.20210721.1610540 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210707_02dd6bb`
 - nixpkgs: `/etc/nixpkgs`
```
Maintainer information:

*Not really sure how to fill this out, I'm sorry!*
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/131328
