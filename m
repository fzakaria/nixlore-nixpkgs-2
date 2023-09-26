From: "Pegasust" <Pegasust@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nvim: patch liblpeg to work with clang on darwin
Date: Tue, 26 Sep 2023 02:53:02 +0000
Message-ID: <257366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257366
X-GitHub-Login: Pegasust
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

This is a better-scoped change to patch broken interaction of neovim-lpeg on darwin.

closes https://github.com/NixOS/nixpkgs/pull/257003
fixes https://github.com/NixOS/nixpkgs/issues/229275

## Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
```
% ❯ nix build .#neovim
warning: Git tree '/Users/htran/local_repos/neovim-nightly-overlay' is dirty

% ❯ nix run nixpkgs#jq -- -e '.nodes."neovim-flake".locked.rev' <flake.lock 
"3387dc4a463c80a01702cdd069dde3d505a4e805"

% ❯ result/bin/nvim --version
NVIM v0.10.0-dev-3387dc4
Build type: Release
LuaJIT 2.1.1693350652
Run "nvim -V1 -v" for more info
```
- [x] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) (or backporting [23.05 Release notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md))
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

A quick way to test this change is to use nightly neovim, `nix build .#neovim` works regardless, only nightly is affected due to the new introduction of lpeg onto neovim post 0.9.2.

There are couple ways to do this. Assuming you use nix flakes, if you use `neovim-nightly-overlay`
```nix
inputs = {
  # neovim-nightly-overlay.url = ...;
  neovim-nightly-overlay.inputs.nixpkgs.follows = "github:pegasust/nixpkgs/nvim-patch-liblpeg";
};
# ...
```
Or, for convenience, I've created a fork for testing
```nix
inputs = {
  neovim-nightly-overlay.url = "github:pegasust/neovim-darwin-overlay/neovim-fix";
};
```
If you have `neovim` cloned locally, you could also test by overriding nixpkgs to follow this PR branch

There's probably another way to just use non-flake nix to test for this that uses `fetchFromGithub`, but I'm a bit rusty on that.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/257366
base-commit: feea24ea2524937bec4644d6d3e860ed55da8cfc
