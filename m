From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] meles: pass go test -skip as a single flag
Date: Sun, 13 Dec 2026 04:56:58 +0000
Message-ID: <601683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601683
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Darwin, `checkFlags` holds `"-skip TestProxyVersionWithConfigHash|..."` (e5bd82b21efb, #589906), and the package sets `__structuredAttrs = true`.  buildGoModule appends `checkFlags` to the `go test` arguments with `concatTo`, so go receives `-skip TestProxyVersionWithConfigHash|...` as one argument and rejects it (`flag provided but not defined`).  `buildGoDir` ignores a failing `go test` when its output contains `no Go files`, so the Darwin checkPhase runs no test.  The same pattern in free5gc-n3iwf and free5gc-udr printed `no Go files in /build/source` and `FAIL . [setup failed]` for every directory in local x86_64-linux builds.

This writes the flag as `-skip=TestProxyVersionWithConfigHash|...`.

Evaluated `checkFlags` on aarch64-darwin:
```
before: [ "-skip TestProxyVersionWithConfigHash|TestProxyVersionWithConfigHash/rules_and_config|TestVersioning|TestProxyVersionWithConfigHash/default_options" ]
after:  [ "-skip=TestProxyVersionWithConfigHash|TestProxyVersionWithConfigHash/rules_and_config|TestVersioning|TestProxyVersionWithConfigHash/default_options" ]
```
The derivation changes only on Darwin.

Sandbox build on a GitHub runner, Nixpkgs 478c8314389e without (before) and with (after) this commit, aarch64-darwin:
```
before: 16 go test calls, 16 x FAIL . [setup failed], 0 ok
after:  16 go test calls, 15 ok, 1 no test files
```
## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/601683
base-commit: 42119f4a80cf6c17bfbc47da81c7ca3c960ae939
