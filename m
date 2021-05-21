From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Revert nixExperimental / nixFlakes changes and deprecate nixFlakes attribute
Date: Fri, 21 May 2021 13:28:13 +0000
Message-ID: <123898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123898
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This reverts #120141, which adds a `nixExperimental` attribute that enables all experimental features in Nix, and makes `nixFlakes` enable the flakes feature by default.

Usage of the `nixFlakes` attribute obscures the fact that it's an experimental feature. Providing a `nixExperimental` attribute (which people will inevitably start using on their production machines) makes it too easy to enable all experimental features, when you should explicitly opt in to the features that you want to try out.

Also, upstream Nix doesn't provide an "enable all experimental features" patch so neither should Nixpkgs.

While I was at it, I made `nixFlakes` into an alias for `nixUnstable`. There no longer is a separate `nixFlakes` package, flake support has been in master for a while.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Added a release notes entry if the change is major or breaking
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/123898
base-commit: 224df6940f0f322c0cfaa8a7c6f58d0b890898df
