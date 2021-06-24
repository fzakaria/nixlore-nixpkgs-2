From: "cideM" <cideM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] vscode: fix source name
Date: Thu, 24 Jun 2021 08:27:04 +0000
Message-ID: <127996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127996
X-GitHub-Login: cideM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This is an attempt at fixing https://github.com/NixOS/nixpkgs/issues/126272

I assume that the source executable name was always kinda buggy depending on how specifically you configured your VSCode installation in Nix. What I've gathered is that there are only ever two possible executable names in the source archive, `code` and `codium`. This commit introduces a `sourceExecutableName` to the `generic.nix` derivation, which is set to the correct executables.

The target executable name is the same as before. I just added one line to a symlink call so that we use our `executableName` instead of keeping the original name from the archive. That way no change is required in `with-extensions`, which is already inheriting `executableName`. It's probably easier to just check the diff than understand this paragraph, sorry.

I tested this on NixOS and Darwin with
```
$ NIXPKGS_ALLOW_UNFREE=1 nix-build -E '{ ... }: let pkgs = import ./default.nix {}; in pkgs.vscode'
$ NIXPKGS_ALLOW_UNFREE=1 nix-build -E '{ ... }: let pkgs = import ./default.nix {}; in pkgs.vscode.override { isInsiders = true; }'
$ NIXPKGS_ALLOW_UNFREE=1 nix-build -E '{ ... }: let pkgs = import ./default.nix {}; in let foo = pkgs.vscode.override { isInsiders = true; }; in (pkgs.vscode-with-extensions.override { vscode = foo; }).overrideAttrs (old: { inherit (foo) pname version; })'
```
###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [x] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Relase notes)](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/127996
base-commit: 9dde08d104a9ce3b22ad375b21d3270a7589fb7a
