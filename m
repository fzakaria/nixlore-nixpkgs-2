From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: R: command not found when building R program
Date: Fri, 06 Aug 2021 09:35:40 +0000
Message-ID: <132877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132877
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I try to package a R script but the build shows `R: command not found`
```
{
  description = "project-stats";

  inputs = {
    flake-utils.url = "github:numtide/flake-utils";
    flake-compat = {
      url = "github:edolstra/flake-compat";
      flake = false;
    };
  };

  outputs = inputs@{ self, nixpkgs, flake-utils, ... }:
    flake-utils.lib.eachSystem ["x86_64-linux"] (system: 
    let
      pkgs = import nixpkgs {
        inherit system;
        overlays = [ self.overlay ];
      };
    in
    {

    packages.project-stats = pkgs.project-stats;

    defaultPackage = pkgs.project-stats;

  }) // {
    overlay = final: prev: {

      project-stats = let

      in
        final.rPackages.buildRPackage {
        # final.stdenv.mkDerivation {
          name = "project-stats";
          version = "0.1.5";

          src = ./.;

          buildInputs = with final.rPackages; [
            devtools
            RCurl

          ];
        };
    };
  };
}
```
result of a nix build
```

warning: Git tree '/home/teto/nova/jinko-stats' is dirty
note: keeping build directory '/tmp/nix-build-r-project-stats.drv-4'
error: builder for '/nix/store/a1xf3s6vc5ix6zaj579qbpppxyc4amiy-r-project-stats.drv' failed with exit code 127;
       last 8 log lines:
       > unpacking sources
       > unpacking source archive /nix/store/r0fpsai621ifhbz7nrir264770l7cx6g-JinkoStats
       > source root is JinkoStats
       > patching sources
       > configuring
       > building
       > installing
       > /nix/store/b39yxip6di5gq3q8513hfvmhfwz4yq77-stdenv-linux/setup: line 1317: R: command not found
       For full logs, run 'nix log /nix/store/a1xf3s6vc5ix6zaj579qbpppxyc4amiy-r-project-stats.drv'.
```
### Expected behavior
it builds.

### Additional context
If I patch pkgs/development/r-modules/generic-builder.nix to pass the absolute path to R, eg. from
```
  rCommand = if requireX then
    ...
  else
    "R";
```
to
```
  rCommand = if requireX then
     ....
  else
    "${R}/bin/R";
```it works.

On a sidenote, the package has a DESCRIPTION file: is it possible to convert that file into a nix derivation ? like a r2nix program would ?

### Notify maintainers

ccing @peti  since I saw several commits from you in the git blame sry if you are not the correct maintainer to ping

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

 - system: `"x86_64-linux"`
 - host os: `Linux 5.13.5, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210707_02dd6bb`
 - nixpkgs: `/home/teto/nixpkgs`
 ```
 
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/132877
