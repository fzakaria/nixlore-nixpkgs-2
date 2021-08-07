From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] python3Packages.spleeter: init at 2.2.2
Date: Sat, 07 Aug 2021 19:03:15 +0000
Message-ID: <133039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133039
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
A tensorflow-based audio source separation tool. I've got fairly decent results with it.

The only downside is that it's designed to pull its models down from github on-demand, which means they could be vulnerable to disappearance and it could be unhelpful if a user doesn't have great network access when they need it.

It might be nice to be able to include some of the models along with the package, however:
 - they're big (hundreds of megs) and this would bloat the package and unnecessarily add to the strain on cache.nixos.org.
 - there isn't any means to do this in the code. I'd have to do some hacking to get it to do this (without breaking the downloading functionality by giving it a readonly models directory), and upstream is very quiet meaning it would probably be our patch forever.

Note that this does actually _download_ the smallest of the available models, but only as a build-time dependency for the tests.

Includes packaging of dependency `norbert` and also added as an application using `toPythonApplication`.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

cc @magnetophon through interest in audio tools.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/133039
base-commit: 06667df72b73dd4a9b7351bc49bc9f7b654711ce
