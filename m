From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] darwin.apple_sdk.frameworks: cleanup, add missing frameworks, fix dependency structure
Date: Fri, 09 Apr 2021 14:44:04 +0000
Message-ID: <118906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118906
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

As part of packaging pyobjc in #102306 and #118851, @SuperSandro2000 and I both discovered that a variety of the frameworks from macOS 10.12 are either missing, or not packaged in a way that lends it to use (because the headers refer to other frameworks, which aren't actually listed properly as dependencies).

This PR:

* fixes GameCenter, so its TBD reexports from GameCenterUI and GameCenterFoundation work correctly
* adds a number of missing frameworks that are wrapped by pyobjc from the 10.12 SDK
* removes the simd headers from MetalKit and puts them into their own lib
* adds all the dependencies required for each framework to be able to evaluate its top-level header files without any other intervention, and checks this. This mechanism is explained in further detail in the commit message, as well as within in the code itself

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [x] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/118906
base-commit: 2a2f1b4025930980843b4e85c4903628303c1d11
