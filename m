From: "HarryMakes" <HarryMakes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] itm-tools: init at 2019-11-15
Date: Fri, 26 Jun 2020 07:14:36 +0000
Message-ID: <91552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91552
X-GitHub-Login: HarryMakes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

**Update**: As per discussion on https://github.com/rust-embedded/itm/pull/24#issue-246096725, the recommended itm-tools will be provided by this proposed Nix package instead. It will install the following binaries for the user:
* `port-demux`: ITM Port Demuxing, which share similar functions as [`itmdump`](https://crates.io/crates/itm)
* `excevt`: Exception Tracing
* `pcsampl`: Program Counter Sampling

~~This tool is available as a binary on crates.io ([link here](https://crates.io/crates/itm)), but its source code and Cargo.lock need to be patched in order to be compiled with Rust >=1.41.0 (corresponding to nixpkgs 20.03).~~

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/91552
base-commit: 6792240ac4d15543524387afed1ebdea01d5d1ea
