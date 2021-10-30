From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] gtkd: 3.9.0 -> 3.10.0 and add possibility to use different D compilers
Date: Sat, 30 Oct 2021 23:29:59 +0000
Message-ID: <143912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143912
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

*   Add the possibility to switch to other compilers:
    Specify the D compiler to use with argument `dcompiler` as some other PRs do. In addition, the attribute is pass-throughed to make it accessible for down-stream packages. (Continued work of #115265)

    *   ~~Possible future work: Fallback to `gdc` where `ldc` are not supported:
    `ldc` seems preferred by packagers here. However, the package currently supports only `x86_64-linux`, `i686-linux` and `x86_64-darwin`.
    Aarch64 build (with gdc) seems to encounter a bug in GDC that generate duplicate symbols and causes `multiple definition` errors. See
    https://github.com/gtkd-developers/GtkD/issues/282
    https://gcc.gnu.org/bugzilla/show_bug.cgi?id=92216
    After the fixed version get merged, we could make `gdc` as the fallback compiler option, so that `gtkd` would build on `aarch64-linux`.~~
    gtkd now compiles on `aarch64-linux` with `ldc`

*   Update 3.9.0 -> 3.10.0
    *   Remove the previously-specified patches
    *   Remove the `dev` output to resolve circular dependency between `out` and `dev` after update (Cc: @hedning )

*   Darwin build seems broken (probably due to the update).

###### Things done

- Built on platform(s)
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/#sec-conf-file))
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [X] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/143912
base-commit: aefcb8f476980ad813140983e3c40f1701efe68f
