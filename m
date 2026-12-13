From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] guile_3_0, chicken, erlang, neovim-unwrapped and 3 more: fix shebangs and enable strictDeps
Date: Sun, 13 Dec 2026 20:29:19 +0000
Message-ID: <602004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602004
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261213202919.21vsJ349nLefIgAAvy5NUnrEhTPWOHsfKSfoTNTtE7M@z>

Adds bashNonInteractive to buildInputs of guile_3_0 (bin/guild), chicken (bin/feathers), erlang (erl, start and the other installed scripts), neovim-unwrapped (runtime/scripts/less.sh) and, where bash is available on the host, every buildLuarocksPackage (the `#!/bin/sh` launchers luarocks writes), because patchShebangs rewrites the shebangs of installed scripts using only host inputs (buildInputs); buildLuarocksPackage keeps it out of the luarocks external dependency path.  Patches guile-config and guile-snarf with `patchShebangs --build`, because they run on the build platform.  Enables strictDeps for chicken, ocamlPackages.cmdliner, ocamlPackages.findlib and erlang; erlang moves wrapGAppsHook3 to nativeBuildInputs and adds openjdk11 there for javac, because strictDeps puts only nativeBuildInputs on PATH, and passes `--with-wx-config` by path, because lib/wx/configure looks for wx-config on PATH and only warns when it is missing.  Built on x86_64-linux, aarch64-linux and aarch64-darwin.  Related: #205690.

Packages: guile_3_0, chicken, ocamlPackages.cmdliner, ocamlPackages.findlib, erlang, buildLuarocksPackage, neovim-unwrapped.

Build evidence: tree 478c8314389e plus the diffs of this series, each output compared with the cached build of 478c8314389e (files, references, shebangs), in runner-sandbox runs 49025101777 <https://github.com/yzhou216/runner-sandbox/actions/runs/49025101777> and 49093899275 <https://github.com/yzhou216/runner-sandbox/actions/runs/49093899275>.  This branch is on staging 2f96f4c08df8.  Since 478c8314389e, staging changed guile_3_0 (structuredAttrs and a pkg-config test added), neovim-unwrapped 0.12.6 to 0.13.0 and ocamlPackages.cmdliner 2.1.1 to 2.1.2; the series hunks apply without conflict.

- x86_64-linux: autogen, beam27Packages.erlang, beamPackages.elixir, chicken, chickenPackages.chickenEggs.srfi-1, erlang, guile-lib, guile_3_0, lua54Packages.busted, lua54Packages.luarocks, luajitPackages.cjson, neovim, neovim-unwrapped, ocamlPackages.cmdliner, ocamlPackages.findlib, ocamlPackages_latest.cmdliner, ocamlPackages_latest.findlib.
- aarch64-linux: autogen, beam27Packages.erlang, beamPackages.elixir, chicken, chickenPackages.chickenEggs.srfi-1, erlang, guile-lib, guile_3_0, lua54Packages.busted, lua54Packages.luarocks, luajitPackages.cjson, neovim, neovim-unwrapped, ocamlPackages.cmdliner, ocamlPackages.findlib, ocamlPackages_latest.cmdliner, ocamlPackages_latest.findlib.
- aarch64-darwin: autogen, beam27Packages.erlang, beamPackages.elixir, chicken, chickenPackages.chickenEggs.srfi-1, erlang, guile-lib, guile_3_0, lua54Packages.busted, lua54Packages.luarocks, luajitPackages.cjson, neovim, neovim-unwrapped, ocamlPackages.cmdliner, ocamlPackages.findlib, ocamlPackages_latest.cmdliner, ocamlPackages_latest.findlib.
- Verdicts: 35 same, 15 intended, 1 ok (rows are attr and system pairs).
- guile_3_0: bin/guild, bin/guile-config and bin/.guile-snarf-wrapped shebangs now point at the store bash.
- lua54Packages.luarocks, lua54Packages.busted, luajitPackages.cjson: the bin/.*-wrapped launchers now point at the store bash instead of /bin/sh.
- neovim-unwrapped: share/nvim/runtime/scripts/less.sh shebang now points at the store bash.
- beamPackages.elixir on aarch64-darwin (ok): only the lib/elixir/bin/mix shebang names elixir's own out path, which follows erlang's hash.
- erlang, beam27Packages.erlang, beamPackages.elixir: built in run 49093899275; the file list includes lib/erlang/lib/wx-*, so wx is still detected.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] aarch64-darwin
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
GitHub: https://github.com/NixOS/nixpkgs/pull/602004
base-commit: b016ba7008a8b440f1bb0c0bc074adb1405b571a
