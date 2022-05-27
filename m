From: "jmgilman" <jmgilman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3.10-watchdog-2.1.8 failing to build on aarch64-darwin
Date: Fri, 27 May 2022 22:48:49 +0000
Message-ID: <175032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175032
X-GitHub-Login: jmgilman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Both the 3.9 and 3.10 versions of [watchdog](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/development/python-modules/watchdog/default.nix) are currently failing to build on aarch64-darwin systems.

### Steps To Reproduce
1. Add `pkgs.python30Packages.watchdog` as a dependency:

```nix
{
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = { self, nixpkgs, flake-utils }:
    flake-utils.lib.eachDefaultSystem (system:
      let
        pkgs = import nixpkgs { inherit system; };
      in
      {
        devShells.default = pkgs.mkShell {
          packages = [
            pkgs.python310Packages.watchdog
          ];
        };
      }
    );
```

2. Attempt to build the package

```bash
$ nix develop
```

### Expected behavior
Expected it to build on aarch64-darwin.

### Screenshots
N/A

### Additional context
[Here is the full error log](https://gist.github.com/jmgilman/acdb801299c879d43a633cc5436ab7aa).

### Notify maintainers
@cillianderoiste 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 21.2.0, macOS 12.1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.7.0`
 - channels(root): `"nixpkgs"`
 - channels(josh): `"darwin"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/175032
