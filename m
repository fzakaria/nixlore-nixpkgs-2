From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] buildPerlPackage: fix patchShebangs when cross-compiling
Date: Sun, 16 Aug 2020 21:29:55 +0000
Message-ID: <95623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95623
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Cross-compiled `perl.dev` contains miniperl compiled for the build arch. When perl is added to `buildInputs`, `perl.dev` ends up in `$HOST_PATH`, causing `patchShebangs` to use `${perl.dev}/bin/perl` as the shebang. A fix is to explicitly only include `perl.out` in `buildInputs`. This bug only occurs with Perl packages with executable scripts, for example `XMLTwig`.

This PR does not affect native builds, because native Perl does not have a `dev` output. I have only tested this PR with cross-compiled `XMLTwig`. I attempted to test git and hydra, but they both depend on ModuleBuild, which [currently cannot be cross-compiled](https://github.com/NixOS/nixpkgs/issues/66741).

cc @alyssais @volth @worldofpeace

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/95623
base-commit: 1e3f09feaa5667be4ed6eca96a984b4642420b83
