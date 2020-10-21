From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] wrap neovim but without its configuration file
Date: Wed, 21 Oct 2020 17:44:23 +0000
Message-ID: <101265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101265
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


###### Motivation for this change
Follow up of https://github.com/NixOS/nixpkgs/pull/101100.

Wrapping the init.vim has some sideeffects https://github.com/NixOS/nixpkgs/issues/55376 .
This PR allows to call wrapNeovim without wrapping its configuration file. Makes sense for home-manager where it can just drop the init.vim in the correct position (also for hackers who would prefer `--cmd "source generatedinit.vim` instead of the current `-u generatedinit.vim`.

I've tried to make commits valid on their own but if we agree on the architecture I can squash them:
- first commit introduces neovimUtils.makeNeovimConfig which returns (mostly) { neovimRcContent (so that home-manager can choose where to write it), wrappedArgs (arguments to pass to the wrapper) }, these arguments can then be completed by the caller depending on the needs.
- second commit introduces wrapNeovim2 (a lower level wrapper), and neovimUtils.legacyWrapper in order not to break older configurations.

I haven't thoroughly tested the part with the manifest generation.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/101265
base-commit: 023abd4ffbb123961d355c79105a91652933ac97
