From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] texlive.combine: improve creation of language files
Date: Sat, 19 Jun 2021 19:01:47 +0000
Message-ID: <127489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127489
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
- Speed up the creation of `language.{dat,def}` (currently, it runs `unique` over *all* packages ~and it builds an auxiliary `hyphens.sed` derivation~). Done in the first commit by adding an `hasHyphens = true;` to `pkgs.nix` based on the content of from `texlive.tlpdb.xz`.
- Fix `language.def` which was missing the footer (second commit) and general improvements to `language.{dat,def}` (third commit).
- Generate `language.dat.lua`, which was not handled at all (fourth commit).

I have tested all three files in `scheme-{infraonly,small,medium,full}` by comparing them against the TeX Live defaults. They all seem fine.

Edit: it turns out I shouldn't drop `hyphens.sed`, PR was rewritten accordingly.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [X] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/127489
base-commit: ee9047870dd7be3cb8160c46bbf27e12eabc27c3
