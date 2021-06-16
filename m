From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] haskellPackages.cabal2nix: wrap with runtime dependencies
Date: Wed, 16 Jun 2021 16:37:08 +0000
Message-ID: <127107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127107
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~Previously the cabal2nix derivations just expected to find
nix-prefetch-* in PATH which we now explictly ensure via `wrapProgram`.
This will increase the closure of cabal2nix, however nix will be
installed anyways usually and nix-prefetch-scripts is relatively small.~~

~~This fixes the extremely unclear message callCabal2nix was failing with
if no suitable cabal file existed which was brought up in the following
issues / PRs:~~

* https://github.com/NixOS/cabal2nix/issues/472
* https://github.com/NixOS/nixpkgs/pull/119123

~~Now at least the normal, intended message is shown (although it is not
great) instead of cabal2nix failing earlier because nix-prefetch-url is
not missing.~~

~~cc @sorki @lf-~~

~~I'm still intent on improving the situation on the cabal2nix side of things,
I think we should make it less eager to fallback to fetcher scripts which
a) need (recursive) nix to write to the store and are thus unsuitable for
import-from-derivation (in stable nix) and b) try to access the network
as part of the fallback chain which is also not possible in the sandbox.~~

~~I'll have to review the code again — either we'll make `file://` more strict
and prevent cabal2nix from ever using `nix-prefetch-*` if that protocol
is used or we add an `--offline` flag to enforce this behavior.~~

###### Motivation for this change

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/127107
base-commit: 05e98197ec78acc6b353692c9dbc15edb92039e5
