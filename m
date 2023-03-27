From: "Garmelon" <Garmelon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/11] vscode-extensions: clean up
Date: Mon, 27 Mar 2023 19:36:28 +0000
Message-ID: <223434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223434
X-GitHub-Login: Garmelon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

A continuation of #223308

- Removes extensions that have vanished from the marketplace or been deprecated
- Renames an extension that moved
- Some more cleanup for consistency

During the creation of this PR, I noticed a few inconsistently capitalized extensions. I could attempt to fix them in this PR, a new PR, or just leave them be:
- `Arjun.swagger-viewer` (-> `arjun.swagger-viewer`)
- `ms-vscode.PowerShell` (-> `ms-vscode.powershell`)
- `rioj7.commandOnAllFiles` (-> `rioj7.commandonallfiles`)
- `WakaTime.vscode-wakatime` (-> `wakatime.vscode-wakatime`)

I also noticed that some aliases throw while others just point to the correct name. Not sure why.

I also noticed that `elixir-lsp.vscode-elixir-ls` is actually `jakebecker.elixir-ls` (which is currently an alias), not the other way around. I assume there is a good reason for this, as per the comment at the top of the file.

###### Things done

- Built on platform(s)
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [X] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/223434
base-commit: 80bbc6ea210823831a1fc2dc4d4a96bf5246a411
