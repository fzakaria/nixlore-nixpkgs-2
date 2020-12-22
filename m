From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] crystal: make things work again when using shards to build
Date: Tue, 22 Dec 2020 04:19:20 +0000
Message-ID: <107369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107369
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Shards 0.12 introduced a new lock file format as well as requiring a .shards.info file in the lib/ directory when building.

So this does a few things:

1. lib/ is no longer a symlink to the store as we need to be able to write to it
2. .shards.info is put where it belongs
3. crystal2nix has support for the new lock file format (still retaining backwards compatibilty with v1)
4. crystal2nix moves out of tree and into it's own repository (this should move to nix-community)
5. updates lucky-cli as an example application that works with the new shards format (this was really the reason for fixing all this stuff up in the first place...)

Cc: @manveru - I stole your `crystal2nix` code - let me know if you have any issues with leaving it under the MIT license.

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/107369
base-commit: af5b6f9ffdb8fd89776b110cfcd145932a2a8439
