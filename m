From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/10] writeShellApplication: init
Date: Tue, 12 Oct 2021 19:36:07 +0000
Message-ID: <141400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141400
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
This adds a new trivial builder, `writeShellApplication`, which is roughtly
equivalent to `writeShellScript` except that it:

1. Sets some default sanity shellopts (`errexit`, `nounset`, `pipefail`)
2. Handles setting `PATH` based on `buildInputs`
3. Uses [`shellcheck`](https://github.com/koalaman/shellcheck) for the `checkPhase`

I've been using something [very similar to this](https://github.com/lovesegfault/nix-config/blob/292700c2c31d8398f87ca28331cf624901a24242/nix/overlays/write-sane-shell-script-bin.nix) in my personal overlay for a long time now, and it provides a _far_ better experience for packaging and maintaining personal apps written in bash.

I've decided to upstream as there's been interest in having something similar in
other projects, and I figured it's best to unify in `nixpkgs` than to end up
with many copy-pasta'd versions.

###### Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/#sec-conf-file))
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/141400
base-commit: cbcbbcc7bc0c3c38d5102562eb723147c5a9be2d
