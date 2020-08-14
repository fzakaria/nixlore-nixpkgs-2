From: "aaronjanse" <aaronjanse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] makeRustPlatform: handle json targets
Date: Fri, 14 Aug 2020 07:25:10 +0000
Message-ID: <95405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95405
X-GitHub-Login: aaronjanse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

I'm working to compile the Redox kernel using Nix, which involves using a custom json target ([x86_64-unknown-none.json](https://gitlab.redox-os.org/redox-os/kernel/-/blob/2057b889ae10bfc9dc0c2bff79e58bcfa4f6c575/targets/x86_64-unknown-none.json)) in buildRustPackage.

At the end of the compile process, the target json path is not "shortened" ([relevant Cargo code](https://github.com/rust-lang/cargo/blob/964a16a28e234a3d397b2a7031d4ab4a428b1391/src/cargo/core/compiler/compile_kind.rs#L151-L168)), causing a failure:
```
    Finished dev [optimized + debuginfo] target(s) in 42.60s
cp: missing destination file operand after 'target//nix/store/dk55xqrgyavw1gizs9b07p71j7przki0-x86_64-unknown-none.json/debug-tmp/'
Try 'cp --help' for more information.
builder for '/nix/store/dhpb8p1nibwr8hw95rymlipcqvw3swrs-redox-iso-latest-x86_64-unknown-redox.drv' failed with exit code 1
error: build of '/nix/store/dhpb8p1nibwr8hw95rymlipcqvw3swrs-redox-iso-latest-x86_64-unknown-redox.drv' failed
```
Ping to @Ericson2314 because I've seen you in relevant Rust community discussions. I'm currently using [cargo-sysroot](https://crates.io/crates/cargo-sysroot) to compile to a custom target using Nix. Once I get everything cleaned up and fully declarative, I'll try to figure out how other Nix people can re-use my code for following tutorials like [os.phil-opp.com](https://os.phil-opp.com/) (assuming there isn't an existing solution for a custom cargo sysroot in Nix derivations).

###### Things done

- added handling for when a buildRustPackage target is defined by a JSON file
- avoided causing existing Rust packages to need to be recompiled

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/95405
base-commit: 33ea7ef8fdbe272ce3b94c33679c865d6b628021
