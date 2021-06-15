From: "jkachmar" <jkachmar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ncurses: Enable '--with-termlib' & '--with-versioned-symbols'
Date: Tue, 15 Jun 2021 20:36:13 +0000
Message-ID: <126991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126991
X-GitHub-Login: jkachmar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This is a riff off of #95141 (which I tried and was unable to use locally to resolve some problems); it should address #89769.

As this is mostly an appropriation of the work @andersk did in #95141 with a few extra items, I'm more than happy to close it in favor of that PR if that's preferable.

###### Things done

In addition to the work covered in #95141, this PR incorporates `--with-versioned-syms` in a manner similar to how OpenSUSE packages up `ncurses` (cf. `--with-versioned-syms` from https://build.opensuse.org/package/view_file/home:rhuitl/ncurses/ncurses.spec).

I've tested this locally with a package that refused to compile due to issues with `ltinfo` and these changes seem to have addressed the compilation failures.

Unfortunately I'm still seeing "no version information available" errors for `libtinfo` so I'm not really sure what to do about that... I've gated the `--with-versioned-syms` stuff behind a flag for now and I'm opening this as a draft PR to hopefully start some sort of discussion around this.

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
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
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/126991
base-commit: 4c971831b73501179e39531f367c3c2b96acff38
