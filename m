From: "tadfisher" <tadfisher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] buildDartPackage: init, dart-sass: init at 1.26.10
Date: Thu, 09 Jul 2020 22:09:55 +0000
Message-ID: <92814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92814
X-GitHub-Login: tadfisher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The `sass` tool is outdated, and is no longer the reference SASS implementation. The reference implementation is now `dart-sass`, which is written in Dart and runs under the Dart VM. However, nixpkgs lacks a convenience builder for Dart applications.

This adds a `buildDartPackage` function, which builds Dart applications using the standard `pub` package manager and `dart` VM from the Dart SDK. The resulting compiled snapshots will run on any architecture supported by the Dart VM. A wrapper script is generated for launching snapshots using the Dart VM built by nixpkgs.

See [doc/languages-frameworks/dart.section.md](doc/languages-frameworks/dart.section.md) ([rendered](https://github.com/tadfisher/nixpkgs/blob/d0c26658b7a18fc9f0c6099daffa5f753cb9a383/doc/languages-frameworks/dart.section.md)) for documentation.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/92814
base-commit: c31de496b516767194c58ccb56c60cfae52dbbc1
