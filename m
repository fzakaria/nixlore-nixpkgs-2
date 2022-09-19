From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nixpkgs module should not allow setting both pkgs and other options
Date: Mon, 19 Sep 2022 12:14:42 +0000
Message-ID: <191910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/191910
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When user sets `nixpkgs.pkgs` option, all other options in `nixpkgs` [except for `overlays`](https://github.com/NixOS/nixpkgs/pull/49256) are silently ignored. This can cause [confusion](https://discourse.nixos.org/t/allowunfree-doesnt-work-with-flake-managed-system/21798).

### Steps To Reproduce
Steps to reproduce the behavior:
1. Save the following file into an empty directory as `flake.nix` not inside any git repository:
  ```nix
  {
    outputs = { self, nixpkgs }: let
      system = "x86_64-linux";
    in {
      nixosConfigurations.test = nixpkgs.lib.nixosSystem {
        inherit system;
        modules = [
          {
            nixpkgs.pkgs = nixpkgs.legacyPackages.${system};
            nixpkgs.config.allowUnfree = true;
          }

          ({ pkgs, ... }: {
            environment.systemPackages = [ pkgs.unrar ];
          })
        ];
      };
    };
  }
  ```
2. Run `nix eval .#nixosConfigurations.test.config.system.path` in there.

The invocation will fail with the following message:

```
error: Package ‘unrar-6.1.7’ in /nix/store/wkwrdlhgx2pkrjb2h1bhck9w07zbqgyi-source/pkgs/tools/archivers/unrar/default.nix:48 has an unfree license (‘unfreeRedistributable’), refusing to evaluate.
```

### Expected behavior
We should add an assertion to the module system to make people aware these options are incompatible.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/191910
