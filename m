From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] tecla: support cross-compilation
Date: Sun, 28 Feb 2021 16:40:48 +0000
Message-ID: <114674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114674
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This small patch helps cross-compilation for tecla, which is a stepping stone to be able to cross-compile libbladeRF and rtl-433 in the future.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
   - python2.7-requests doesn't build, but apparantly that's known: https://github.com/NixOS/nixpkgs/pull/106599/files#diff-857098592df0045379db0f24793dbed58feb22b927b2ef88d3a9106fa0d67692R69
   - tamarin-prover doesn't build (also seems known: https://github.com/NixOS/nixpkgs/pull/110038#issuecomment-786315376)
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages failed to build:

- gr-ais (gnuradio-ais)
- gr-gsm (gnuradio-gsm)
- gr-osmosdr (gnuradio-osmosdr)
- gnuradio-with-packages
- qradiolink
- tamarin-prover

  14 packages built:

- cubicsdr
- dump1090
- gqrx
- libbladeRF
- maude
- python37Packages.soapysdr-with-plugins
- python38Packages.soapysdr-with-plugins
- python39Packages.soapysdr-with-plugins
- rtl_433
- sdrangel
- soapybladerf
- soapysdr-with-plugins
- tecla
- welle-io

Building the cross package (for aarch64): `nix build .#pkgsCross.aarch64-multiplatform.tecla`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/114674
base-commit: 466606e5a42a88d8a98f25ef167e9a35232fe98e
