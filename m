From: "al3xtjames" <al3xtjames@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nodePackages.thelounge fails to build
Date: Wed, 22 Jun 2022 04:03:11 +0000
Message-ID: <178528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/178528
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. Add `services.thelounge.enable=true` to `configuration.nix` and run `nixos-rebuild`.
2.  Observe the following error:

### Build log
```
error: hash mismatch in fixed-output derivation '/nix/store/zdmxinjclx7bhwdi2rxw4mhckg9v6cfr-node-sqlite3-918052b.drv':
         specified: sha256-ec96SZpzXrYMPJVhlWmRAWIBjfhpj/XEOzc4ZjToB18=
            got:    sha256-aVBFmkxZsosRJtUuZ+cipdEVD7rP7tt6nfpGd4oWigQ=
error: 1 dependencies of derivation '/nix/store/w5lb2xjnds4bbanyrhc59vdgfwf7yz0w-thelounge-4.3.1.drv' failed to build
building '/nix/store/ydc9ln3sfxzqayvr9z3cnxa588f4b16w-perl-5.34.1-env.drv'...
error: 1 dependencies of derivation '/nix/store/r1dgbvd6p85nwi4g2mg1wmny05i57d57-system-path.drv' failed to build
```
### Additional context
This started failing on Hydra with https://hydra.nixos.org/build/180616880. I narrowed this down to 7245b3fb673e8c81596ee13b797d6538b6a91955, which changed the sha256 of the version of node-sqlite3 used by nodePackages.thelounge. I ran `nixpkgs/pkgs/dev/node-packages/generate.sh` in a local copy of nixpkgs and it restored the original sha256, so I think this may have been a mistake. I opened #178401 to revert the sha256 change, though I'm not sure if this will break anything.

### Notify maintainers

@winterqt

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-linux"`
 - host os: `Linux 5.15.46-hardened1, NixOS, 22.11 (Raccoon)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.9.1`
 - channels(root): `"nixos-21.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/178528
