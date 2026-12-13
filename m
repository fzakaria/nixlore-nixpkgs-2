From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] doc/lua: describe what lua and luaPackages refer to
Date: Sun, 13 Dec 2026 15:55:41 +0000
Message-ID: <601906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601906
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261213155541.uHAO_S8m1gdbxTUA_PUymE8RQ_Q3746AjaztRyPsIok@z>

The Lua manual says `lua` and `lua5` point at `lua5_5`, and that `lua.withPackages` passes `luaPackages`. Neither is true: `lua` and `lua5` refer to `lua5_5_compat`, which keeps deprecated functions such as `math.pow`, while `luaPackages` refers to `lua55Packages`, whose libraries are built against `lua5_5`.

This documents the difference: `lua.pkgs` is a separate package set from `luaPackages`, Hydra does not build it, and libraries from the two sets cannot share one environment because each brings its own `bin/lua`.

Part of #570322. Documentation only, no rebuilds. Whether the two defaults should be brought back in line is a separate question.

#424906 rewrites the same section; whichever lands second will need a small rebase.

Checked on x86_64-linux at `6c1622dad225`:

- `lua` and `lua5` evaluate to `lua5_5_compat`, and `luaPackages.lua` to `lua5_5`.
- `math.pow` exists in `lua5_5_compat` and not in `lua5_5`.
- `nix-build --dry-run -A lua5_5_compat.pkgs.luacheck` wants to build 23 derivations.
- `lua5_5_compat.withPackages (_: [ lua55Packages.inspect ])` fails with conflicting `bin/lua` paths.
- `nix-build doc` succeeds.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/601906
base-commit: 5c0773e67a0c34bcbb5c30ea7db68d17b2544424
