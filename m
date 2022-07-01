From: "cid-chan" <cid-chan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `systemd.user.slices.<name> = {}` causes an error
Date: Fri, 01 Jul 2022 19:49:24 +0000
Message-ID: <179837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179837
X-GitHub-Login: cid-chan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`systemd.user.slices.<name> = {};` causes an error

### Steps To Reproduce
Consider this flake:
```nix
# flake.nix
{
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
  };

  outputs = { self, nixpkgs }: {
    nixosConfigurations.default = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";
      modules = [
        ({
          boot.isContainer = true;
          systemd.user.slices.app-test = {};
        })
      ];
    };
  };
}
```
```json
{
  "nodes": {
    "nixpkgs": {
      "locked": {
        "lastModified": 1656461576,
        "narHash": "sha256-rlmmw6lIlkMQIiB+NsnO8wQYWTfle8TA41UREPLP5VY=",
        "owner": "nixos",
        "repo": "nixpkgs",
        "rev": "cf3ab54b4afe2b7477faa1dd0b65bf74c055d70c",
        "type": "github"
      },
      "original": {
        "owner": "nixos",
        "ref": "nixos-unstable",
        "repo": "nixpkgs",
        "type": "github"
      }
    },
    "root": {
      "inputs": {
        "nixpkgs": "nixpkgs"
      }
    }
  },
  "root": "root",
  "version": 7
}
```
Build the system closure with `nix build .#nixosConfigurations.default.config.system.build.toplevel`

### Expected behavior
A new slice-unit is created.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.43, NixOS, 22.11 (Raccoon), 22.11.20220608.e0169d7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.9.0pre20220530_af23d38`
 - nixpkgs: `/run/current-system/sw/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/179837
