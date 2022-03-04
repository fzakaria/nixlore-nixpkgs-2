From: "austinbutler" <austinbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] vimPlugins: check cargoSha256 in update script
Date: Fri, 04 Mar 2022 20:48:27 +0000
Message-ID: <162815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162815
X-GitHub-Login: austinbutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Currently the update script will update the Vim plugins, but it won't check or update the `cargoSha256` that some of them depend on. This leads to broken builds being merged to `master`.

See:
- https://github.com/NixOS/nixpkgs/pull/162711
- https://github.com/NixOS/nixpkgs/pull/147937
- https://github.com/NixOS/nixpkgs/pull/137391
- https://github.com/NixOS/nixpkgs/pull/126024
- https://github.com/NixOS/nixpkgs/pull/155202

And probably more my search didn't find.

The idea here is to run `nix-build` on the plugins that have a `cargoSha256` to surface errors immediately.

Here's what the tail end of the output looks like:

```
error: builder for '/nix/store/w4bmd70bsd8l8k1rbgp1nhfyalq2s9q2-maple.drv' failed with exit code 1
error: 1 dependencies of derivation '/nix/store/9vyww6dqj5jxbvw28f4fjkg1z9lk2w2m-vimplugin-vim-clap-2022-03-18.drv' failed to build
/nix/store/mdywzjw23q63jkvznbxlaag46g3ykykr-vimplugin-vim-markdown-composer-2022-01-04
ERROR: Failed to build the following plugins with Rust dependencies: vimPlugins.vim-clap
Updates to the 'cargoSha256' in 'overrides.nix' may be needed
```

###### Things done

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
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.05 Release Notes (or backporting 21.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2205-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/162815
base-commit: 6c4bc083e1eee3eb03baa3eeff715238aa29a284
