From: "ony" <ony@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] pidgin: 2.13.0 -> 2.14.6
Date: Sun, 11 Jul 2021 18:59:06 +0000
Message-ID: <129962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129962
X-GitHub-Login: ony
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Closes https://github.com/NixOS/nixpkgs/issues/95296 by picking up https://github.com/NixOS/nixpkgs/pull/102318

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
  *(~for `wip` it doesn't seem to do actual builds, but~ for `pr 129962` it seems 27 packages were built and then I got dropped into bash)*
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Relase notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).
*~(missing `meta.maintainers` for `libgnt`)~*
```sh
nix run github:jtojnar/nixpkgs-hammering pidgin libgnt
```
*(didn't touched old warnings for `pidgin` to avoid noisy diff)*

Changes from https://github.com/NixOS/nixpkgs/pull/102318 :
- Point to latest versions of `libgnt` and `pidgin`.
- Address comments from @SuperSandro2000 .
- Fix most of warnings for `libgnt`  reported by `nixpkgs-hammering`.

P.S. @vcunat , do you mind if I'll put you as a maintainer of ~`libgnat`~ `libgnt`?
You are author of original 1eb1fbe926253a8ffb19ffb188dc15fe23bf1ebb for adding it. And you already maintainer of `pidgin` that requires this package. :slightly_smiling_face:

---
GitHub: https://github.com/NixOS/nixpkgs/pull/129962
base-commit: 91ffffd90404331e0af54fa3fb8063f2f849a321
