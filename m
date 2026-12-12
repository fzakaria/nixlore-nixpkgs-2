From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/10] asc, cgui, cl-launch, cvc3 and 6 more: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 22:30:20 +0000
Message-ID: <601557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601557
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212223020.6gmpX2U8bXnP7l42UnxbnPlcdwBT1J_ZK73g-IBFl7Y@z>

Adds bashNonInteractive to buildInputs for the shebangs of installed scripts (cl-launch, gp2c, jmol, polymake, vifm), because patchShebangs uses only host inputs for installed scripts.  Moves perl and zip (asc), allegro (cgui), flex, bison and perl (cvc3), perl (gp2c) and SDL (unscii) to nativeBuildInputs and passes store paths of wx-config, sdl-config and freetype-config (asc), allegro-config (cgui), perl, enscript and the CUPS backend directory (foomatic-filters) and singular (polymake) through flags or postPatch, because strictDeps puts only nativeBuildInputs on PATH during the build.  unscii keeps SDL and SDL_image in buildInputs for the libraries of bm2uns.  Built on x86_64-linux, aarch64-linux and aarch64-darwin.  Related: #205690.

Packages: asc, cgui, cl-launch, cvc3, foomatic-filters, gp2c, jmol, polymake, unscii, vifm, vifm-full.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/601557
base-commit: f8601f91b3fb5ce8bac67c125a29b2ea1c2adb35
