From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.sip4: flatten pythonImportsCheck
Date: Sun, 13 Dec 2026 05:39:31 +0000
Message-ID: <601703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601703
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pythonImportsCheck = [ (lib.optional (pythonOlder "3.12") sip-module) "sipconfig" ]` evaluates to `[ [ ] "sipconfig" ]` on Python 3.12 and later.  Since buildPythonPackage defaults to `__structuredAttrs = true` (a8383b633210, #554025), the builder writes into `.attrs.sh` only arrays whose elements are all strings, numbers, booleans or null, so the whole `pythonImportsCheck` attribute is skipped and pythonImportsCheckPhase checks nothing.  On Python 3.11 neither `sip` nor `sipconfig` is imported.

This flattens the list: `lib.optional (pythonOlder "3.12") sip-module ++ [ "sipconfig" ]`.

`declare -p pythonImportsCheck` in the builder (x86_64-linux):
```
before: declare: pythonImportsCheck: not found
after:  declare -a pythonImportsCheck=([0]="sipconfig")
```
Local build, pythonImportsCheckPhase:
```
before: Executing pythonImportsCheckPhase
after:  Executing pythonImportsCheckPhase
        Check whether the following modules can be imported: sipconfig
```
Evaluated `pythonImportsCheck` after: `python3Packages` `[ "sipconfig" ]`, `python311Packages` `[ "sip" "sipconfig" ]`.  Rebuilds `python3Packages.sip4` and `python3Packages.libsavitar`.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/601703
base-commit: fe1c6978ce8254928e8a75a4d841f55c07a3e1db
