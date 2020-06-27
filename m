From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] [WIP] lossless-cut: Init at version 3.23.7
Date: Sat, 27 Jun 2020 18:47:56 +0000
Message-ID: <91683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91683
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a draft to package [lossless-cut](https://github.com/mifi/lossless-cut) .
As a beginner, I may need help from others often.
Any advise, contributions or corrections are more than welcome. If you would like to be added as a maintainer, please go ahead or inform me.

###### Motivation for this change
LosslessCut is an intuitive GUI application that cuts videos/audios losslessly.
If applied, we will be able to natively install this app.

###### Things done
Create a simple `default.nix` that makes use of `mkYarnPackage`.
Create `yarn.nix` using `yarn2nix`.
Add entry lossless-cut to `all-packages.nix`.

Takes 50 minutes to build on my slow usb-stick-based NixOS system,
and most of the time is spent on the node dependencies.
Closure size: 1,614,691,296 bytes, where
$out/libexec/lossless-cut/node_modules occupies 686,152,094 bytes.

Problem: $out/bin is empty.
TODO: Add something to the `installPhase`.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/91683
base-commit: ce6bc4dbc7821bc271e6ae5d25b57075c4ce877f
