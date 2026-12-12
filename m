From: "xokdvium" <xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/8] boost193: 1.93.0-beta1 -> 1.93.0, boost{180,182,189}: drop, nix: use boost193, clean up nix reverse dependencies
Date: Sat, 12 Dec 2026 20:10:34 +0000
Message-ID: <601518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601518
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212201034.TbftRA-3qvKJlRfqOb3kgaMQWz6YwzEaxB1AV35dNXc@z>

Several things:

- `1.93` has properly out now, so update from `beta.1` to `1.93.0` proper.
- Make `nix` use it always. 1.93 is the first version after `1.89` which we can upgrade to without regressions.
- Drop boost versions that are no longer used in tree. There's already plenty of outdated boost versions.
- Fix consumers of `nix` libraries. They were adding `boost` and `nlohmann_json` manually to `buildInputs`. That is wrong because it wasn't the boost version that's actually used by nix and if it were actually used, it would be a blatant ODR violation. Both dependencies are propagated by nix libraries already, so the manually specified inputs can be dropped and the build will pick up the right packages automagically.
- Apply patch to boost 1.93 to fix build with musl: https://github.com/boostorg/serialization/commit/3e4f164ed226215bf2772a4f04a621a516d7978c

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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/601518
base-commit: 1daf0b31a01720086ec76cd89c7e59f6fc45cc25
