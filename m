From: "attila-lendvai" <attila-lendvai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] bee: make it able to start n instances
Date: Sun, 21 Feb 2021 19:25:21 +0000
Message-ID: <113940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113940
X-GitHub-Login: attila-lendvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


** ***ABANDONED*** see comment **

#### Motivation for this change

due to architectural reasons the way to scale up the storage that you provide in the Swarm is to run multiple Bee nodes (as opposed to increasing the storage capacity of a single Bee instance).

#### Status

it was ready for merging at one point, but i'm abandoning it. it's been months since i haven't played with this.

i have stopped working on it mostly because it was a struggle to work in the NixOS service system that was designed for much simpler use-cases than what's needed for bee.

i have pushed a WIP commit into this PR for prosperity. it contains useful, but untested/unbaked changes that i have made while i tried to introduce a new abstraction called `swarm` (bee nodes always join a swarm; e.g. `testnet`, `mainnet`, or a company-wide private network, etc).

my current pursuit is to add the same to Guix.

#### Notes

- i'm doing some magic in the nix files, reaching across them into each other, that may or may not be best practice. e.g. `config.services.bee.settings.clef-signer-enable` in `bee-clef.nix`, to default the `instanceCount` to that of the `bee` config.

#### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/113940
base-commit: fd70eae72fddf2f7e1556c7705d3ad4bb97cb551
