From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] luaPackages: add some lua packages
Date: Thu, 12 Oct 2023 20:20:52 +0000
Message-ID: <260759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260759
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

@teto these are dependencies of rocks.nvim:

- luaPackages.toml (depends on sol2)
- luaPackages.toml-edit (depends on luaPackages.luarocks-build-rust-mlua)
- nui-nvim

toml-edit requires cargo to build, and toml tries to pull dependencies using git submodules, ~which is why I didn't put them in the generated-packages.nix~.

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) (or backporting [23.05 Release notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md))
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

 Output of `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`
```console
21 packages added:
lua51Packages.luarocks-build-rust-mlua (init at 0.1.2-1) lua51Packages.nui-nvim (init at 0.2.0-1) lua51Packages.toml (init at 0.3.0-0) lua51Pa
ckages.toml-edit (init at 0.1.4-1) lua52Packages.luarocks-build-rust-mlua (init at 0.1.2-1) lua52Packages.nui-nvim (init at 0.2.0-1) lua52Pack
ages.toml (init at 0.3.0-0) lua52Packages.toml-edit (init at 0.1.4-1) lua53Packages.luarocks-build-rust-mlua (init at 0.1.2-1) lua53Packages.n
ui-nvim (init at 0.2.0-1) lua53Packages.toml (init at 0.3.0-0) lua53Packages.toml-edit (init at 0.1.4-1) lua54Packages.luarocks-build-rust-mlu
a (init at 0.1.2-1) lua54Packages.nui-nvim (init at 0.2.0-1) lua54Packages.toml (init at 0.3.0-0) lua54Packages.toml-edit (init at 0.1.4-1) lu
ajitPackages.luarocks-build-rust-mlua (init at 0.1.2-1) luajitPackages.nui-nvim (init at 0.2.0-1) luajitPackages.toml (init at 0.3.0-0) luajit
Packages.toml-edit (init at 0.1.4-1) sol2 (init at 3.3.1)

$ nix --experimental-features nix-command build --no-link --keep-going --option build-use-sandbox relaxed -f /home/mrcjk/.cache/nixpkgs-review
/rev-c701eeb3170af4d5ee64e9abdf8b5df9aa571d00/build.nix
error: builder for '/nix/store/39wlbyjcshl5fg2advj8xyw2y68yyjbi-review-shell.drv' failed with exit code 1;
       last 8 log lines:
       > unpacking sources
       > patching sources
       > Executing cargoSetupPostPatchHook
       > Validating consistency between /build/Cargo.lock and /Cargo.lock
       > /nix/store/q56n7lhjw724i7b33qaqra61p7m7c0cd-diffutils-3.10/bin/diff: /build/Cargo.lock: No such file or directory
       > /nix/store/q56n7lhjw724i7b33qaqra61p7m7c0cd-diffutils-3.10/bin/diff: /Cargo.lock: No such file or directory
       > ERROR: Missing Cargo.lock from src. Expected to find it at: /build/Cargo.lock
       > Hint: You can use the cargoPatches attribute to add a Cargo.lock manually to the build.
       For full logs, run 'nix log /nix/store/39wlbyjcshl5fg2advj8xyw2y68yyjbi-review-shell.drv'.
21 packages built:
lua51Packages.luarocks-build-rust-mlua lua51Packages.nui-nvim lua51Packages.toml lua51Packages.toml-edit lua52Packages.luarocks-build-rust-mlu
a lua52Packages.nui-nvim lua52Packages.toml lua52Packages.toml-edit lua53Packages.luarocks-build-rust-mlua lua53Packages.nui-nvim lu<details>a53Package
s.toml lua53Packages.toml-edit lua54Packages.luarocks-build-rust-mlua lua54Packages.nui-nvim lua54Packages.toml lua54Packages.toml-edit luajit
Packages.luarocks-build-rust-mlua luajitPackages.nui-nvim luajitPackages.toml luajitPackages.toml-edit sol2
```
I'm not sure what to do with the error message in `nixpkgs-review`.
All packages I added build successfully on my machine.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/260759
base-commit: 27479dd6d71b2c35ccacf0d74a7358cda1dee058
