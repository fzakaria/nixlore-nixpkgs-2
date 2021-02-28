From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] perlPackages: make meta.position point to the right location
Date: Sun, 28 Feb 2021 11:40:00 +0000
Message-ID: <114647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114647
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently on master `meta.position` points to `lib/attrsets.nix:362` for
all perlPackages. The culprit turns out to be `lib.recursiveUpdate` which
does the heavy lifting of merging the meta set provided in
perl-packages.nix and the preset values for homepage and platforms.
This function internally uses `lib.zipAttrsWithNames`.

The fix is just removing `lib.recursiveUpdate` and merging the meta set
manually because the rest of the stuff we are looking to merge in
buildPerlPackage is not nested.

Note that this fix only corrects the situation for perlPackages that set
meta.description: If meta.description is missing, stdenv.mkDerivation
tries to find name and version which are currently always redefined in
buildPerlPackage, so meta.position will point to
`pkgs/development/perl-modules/generic/default.nix` in those cases.
However the removal of the `name` and `version` redefinitions there are
a pending TODO, so this should fix itself at some point. Also it is
entirely possible to just add descriptions for the remaining
perlPackages without one (which wouldn't be good anyways)!

###### Motivation for this change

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
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/114647
base-commit: 5a0fc991018d7015e102ecffd3e142da631e7fdc
