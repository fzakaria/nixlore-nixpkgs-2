From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] ETH2 Validator node support
Date: Sun, 06 Dec 2020 13:32:01 +0000
Message-ID: <106063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106063
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

**This is still work in progress, I'm currently testing and tweaking the modules: Don't us it yet as a mainnet validator. (Unless you know what you are doing).**.

Provide all the necessary services to allow running an [ETH2 validator](https://ethereum.org/en/eth2/staking/) on NixOS.

- [x] Services for ETH1 nodes
  - [x] [openethereum](https://github.com/openethereum/openethereum)
  - [x] [geth](https://github.com/ethereum/go-ethereum)
- [x] Services for ETH2 beacon and validator nodes
   - [x] [lighthouse](https://github.com/sigp/lighthouse)
- [ ] Package validator software
  - [ ] [lighthouse-ethereum](https://github.com/sigp/lighthouse)
  - [x] [lighthouse-ethereum-bin](https://github.com/sigp/lighthouse)

Open Points:

- [x] Package lighthouse from source. Currently the binary is packaged as the depndencies fo lighthouse can't be vendored. Fixed with v1.1.1. I will still provide an additional binary package as a fallback in case packaging issues arise again in the future.
- [ ] Create documentation how to setup a ETH2 validator
- [ ] lighthouse 1.1.1 build requires rust 1.50 https://github.com/NixOS/nixpkgs/pull/112792

Related MRs:

- [ ] #106983
- [ ] https://github.com/NixOS/nixpkgs/pull/113649

The goal is to have this all ready on unstable for the 21.05 stable release so that everybody can run a validatr node on stable.
This probably also means we should define that we will backport new releases of the involved packages to stable branches.

In addition to the official documentation a lot of the best practice was taken from the following sources:
- https://github.com/eth2-educators/eth2-docker
- https://someresat.medium.com/guide-to-staking-on-ethereum-2-0-ubuntu-lighthouse-41de20513b12

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/106063
base-commit: 1821fb45139fa9788d718774bdb5767ac1a0dfc3
