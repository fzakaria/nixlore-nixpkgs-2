From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] osm2pgsql: use libs from NixPkgs instead of vendored ones
Date: Sun, 28 Jun 2020 22:50:10 +0000
Message-ID: <91743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91743
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

osm2pgsql "vendors" (i.e. contains in its own repo the source of) two libraries we have in NixPkgs and would build against and use these bundled versions by default:

- libosmium
- protozero

These changes makes osm2pgsql compile against and use the respective libraries from NixPkgs instead. Further, I'm adding myself as an additional maintainer.

###### Motivation for this change

This avoids having to build libosmium and protozero as part of osm2pgsql when already-built store paths can be used instead.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
---
Result of `nixpkgs-review` [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:
- osm2pgsql

---
GitHub: https://github.com/NixOS/nixpkgs/pull/91743
base-commit: 7419b8dacc28ceb97fd7f327dd05c966ca744da6
