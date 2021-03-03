From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/14] treewide: fix or enable darwin build for many packages
Date: Wed, 03 Mar 2021 12:12:59 +0000
Message-ID: <114976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114976
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
This is going to be one of many PRs. I created a [query script](https://github.com/siraben/nixpkgs/commit/b3c5aa660d43d2c22d38bf8d14c0e3bca8495ea6) to be able to find packages with no buildInputs that don't have darwin in the `meta.platforms`. Sometimes this was due to a lack of having a `meta.platforms` at all, but in many cases simply expanding the `meta.platforms` to include darwin fixed the issue. Otherwise I had to do minor changes to get it to build (hence why I chose packages with `buildInputs = []`).

Over 1000 packages were returned by my script and so it would be better to do this in small PRs at a time.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [x] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/114976
base-commit: 13555bc0e8246caeac5670a4f44735b8617e4987
