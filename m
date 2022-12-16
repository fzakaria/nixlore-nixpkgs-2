From: "deejayem" <deejayem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] fzf-git-sh: init at unstable-2022-09-30
Date: Fri, 16 Dec 2022 16:48:15 +0000
Message-ID: <206427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206427
X-GitHub-Login: deejayem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Add fzf-git.sh as fzf-git-sh.

https://github.com/junegunn/fzf-git.sh - "bash and zsh key bindings for Git objects, powered by fzf"

I'm not sure if this belongs here (`pkgs/shells/`), or in `pkgs/applications/version-management/git-and-tools/`, but as all it does is provide keybindings when the installed file is sourced, I thought this was a good place.

To test:
- With bash: `nix-build -A fzf-git-sh && source result/share/fzf-git-sh/fzf-git.sh`, then try hitting e.g. ctrl-g ctrl-f (files) or ctrl-g ctrl-b (branches).
- With zsh: the same approach will *probably* work, but some zsh config/plugins can cause odd behaviour where the shell exits after sourcing the file. For me, adding the source command to my `~/.zshrc` (rather than doing it interactively), and then running `exec zsh` to restart the shell resolves this. Alternatively, use `zsh -f` to start zsh without reading your config, and then sourcing `fzf-git.sh` should work fine.

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] x86_64-darwin
  - [ ] aarch64-darwin
- [x] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/206427
base-commit: cd39b90b6f5c7333116c75b1cb9a132cf2d56714
