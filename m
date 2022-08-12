From: "RyanGibb" <RyanGibb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Can't build nixOS from a `flake.nix` without a `configuration.nix`
Date: Fri, 12 Aug 2022 12:50:39 +0000
Message-ID: <186283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/186283
X-GitHub-Login: RyanGibb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When trying to build nixos from a `flake.nix`
```
/etc/nixos $ sudo nixos-rebuild switch --impure
[sudo] password for ryan:
warning: Git tree '/etc/nixos' is dirty
building the system configuration...
warning: Nix search path entry '/etc/nixos/configuration.nix' does not exist, ignoring
error: file 'nixos-config' was not found in the Nix search path (add it using $NIX_PATH or -I)

       at /nix/store/a1hqv3r49ds31rkxcfkq3ic6vq6dcw8w-source/nixos/modules/system/activation/top-level.nix:352:68:

          351|         config.system.copySystemConfiguration
          352|         ''ln -s '${import ../../../lib/from-env.nix "NIXOS_CONFIG" <nixos-config>}' \
             |                                                                    ^
          353|             "$out/configuration.nix"
(use '--show-trace' to show detailed location information)
```
Running `touch configuration.nix` fixes this.

The flake is here for reference: github.com/RyanGibb/nixos/

---
GitHub: https://github.com/NixOS/nixpkgs/issues/186283
