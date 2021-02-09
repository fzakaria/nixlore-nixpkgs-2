From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] buildMix: fix: initial try
Date: Tue, 09 Feb 2021 07:36:57 +0000
Message-ID: <112477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112477
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
buildMix is broken
More details on https://github.com/NixOS/nixpkgs/issues/105002

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [x] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

Here are instructions on how to test.
- clone the following repo https://github.com/happysalada/nix_demo
- run `nix-build ./build.nix` in it.
(I have added the instructions in the beam-section to the build.nix file).

(upon your first try, nix will complain that the sha256 is empty, I'm just leaving this empty so that everybody can verify by themselves.)
(please remember that in order to run the release you will need to set the env var RELEASE_TMP to a writable directory)

Here are the questions I have that are open
- by including the building of the js dependencies, the build does not seem to be a Fixed Output Derivation. By trying to add the following three lines at the end of the buildMix file
```
  outputHashAlgo = "sha256";
  outputHashMode = "recursive";
  outputHash = sha256;
```
it can be verified, that whatever sha256 output is given, the resulting hash will always be different.
I have to say I'm a little puzzled as to why that is the case.
.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/112477
base-commit: 5db7e33f1d642852764ce0f756b98cff09cad23f
