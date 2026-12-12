From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nanopb: add tests for running nanopb_generator.py directly
Date: Sat, 12 Dec 2026 21:50:16 +0000
Message-ID: <601544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601544
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The existing `passthru.tests` only exercise `protoc-gen-nanopb`, so nothing guards the `nanopb_generator.py` entry point. This adds two tests for it:

- `generator-py-without-protoc`: runs `${nanopb}/bin/nanopb_generator.py` with no `protoc` on `PATH`. The generator shells out to `protoc`, so the package has to bring it along (the `--prefix PATH` added in b78e31ba9902).
- `generator-py-ignores-user-site`: puts a broken `google.protobuf` in the user site-packages and checks that the generator still uses the protobuf it was built against (`PYTHONNOUSERSITE` from the Python wrapper). The test unsets the `PYTHONNOUSERSITE=1` that Python's setup hook exports for the build, to model an interactive shell.

Both pass on master. Both fail with #599542 applied, which replaces the wrapper with the unwrapped script:

- without-protoc: `FileNotFoundError: [Errno 2] No such file or directory: 'protoc'`
- ignores-user-site: `ImportError: shadowed protobuf from the user site was imported`

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy]. The tests and this description were written with Claude Code; I reviewed them and ran them.
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [x] [Package tests] at `passthru.tests`.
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

🤖 Generated with [Claude Code](https://claude.com/claude-code)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/601544
base-commit: 99a61e6c29b39c59b3cfd1586b36a707c3c5c214
