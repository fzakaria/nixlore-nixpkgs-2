From: "rehno-lindeque" <rehno-lindeque@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Export all nixos/modules/profiles from nixpkgs flake
Date: Fri, 11 Mar 2022 00:08:20 +0000
Message-ID: <163635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163635
X-GitHub-Login: rehno-lindeque
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Exports profiles [described in the manual](https://nixos.org/manual/nixos/stable/index.html#ch-profiles) from the nixpkgs flake as `nixosModules`.

It cleans up the current somewhat inconvenient source code reference of profiles
```nix
{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-21.11";
  };
  outputs = { self, nixpkgs }: {
    nixosConfigurations.my-desktop = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";
      modules = [
        "${nixpkgs}/nixos/modules/profiles/hardened"  # <-
        ./configuration.nix
      ];
    };
  };
}
```
Into a more cleanly referenced nixos module:
```nix
{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-21.11";
  };
  outputs = { self, nixpkgs }: {
    nixosConfigurations.my-desktop = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";
      modules = [
        nixpkgs.nixosModules.hardened  # <-
        ./configuration.nix
      ];
    };
  };
}
```
It also provides a bit more guidance to people who previously relied on `<nixpkgs/nixos/modules/profiles/hardened.nix>` via `NIX_PATH` and are transitioning to flakes.

This was also suggested in the PR where `nixpkgs.nixosModules.notDetected` was exported https://github.com/NixOS/nixpkgs/pull/68897/commits/26e4d09c9cd847a0453d3edb730b9dfe3b1add57#r336158169.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/163635
base-commit: 767b5c1730fb13d7dc52b7eafefa29fdb3c1b36a
