From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] free5gc-n3iwf, free5gc-udr: pass go test -skip as a single flag
Date: Sun, 13 Dec 2026 04:53:56 +0000
Message-ID: <601680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601680
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Both packages set `__structuredAttrs = true` and `checkFlags = [ "-skip TestX" ]` since their init (5e76434b95a1, 8c92ef74f6e4, #513782).  buildGoModule appends `checkFlags` to the `go test` arguments with `concatTo`, so go receives `-skip TestX` as one argument.  `go test` rejects it (`flag provided but not defined`), and `buildGoDir` ignores the failure because the output contains `no Go files`.  The checkPhase runs no test.

This writes the flag as `-skip=TestX`.

Before (x86_64-linux, local builds with the old flags):
```
no Go files in /build/source
FAIL	. [setup failed]
```
After, free5gc-n3iwf:
```
ok  	github.com/free5gc/n3iwf/internal/context	0.135s
ok  	github.com/free5gc/n3iwf/internal/gre	0.002s
ok  	github.com/free5gc/n3iwf/internal/ike	0.012s
ok  	github.com/free5gc/n3iwf/internal/nas/nas_security	0.003s
ok  	github.com/free5gc/n3iwf/internal/ngap	0.013s
ok  	github.com/free5gc/n3iwf/internal/ngap/message	0.009s
```
After, free5gc-udr:
```
ok  	github.com/free5gc/udr/internal/sbi	0.025s
ok  	github.com/free5gc/udr/internal/util	0.011s
```
Sandbox builds on GitHub runners, Nixpkgs 478c8314389e without (before) and with (after) this commit, x86_64-linux and aarch64-linux:
```
free5gc-n3iwf before: go test [-skip TestCheckIKEMessage], 6 x FAIL . [setup failed], 0 ok
free5gc-n3iwf after:  go test [-skip=TestCheckIKEMessage], 6 ok
free5gc-udr before:   go test [-skip TestUDR_InfluData_CreateThenGet], 2 x FAIL . [setup failed], 0 ok
free5gc-udr after:    go test [-skip=TestUDR_InfluData_CreateThenGet], 2 ok
```
## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/601680
base-commit: 42119f4a80cf6c17bfbc47da81c7ca3c960ae939
