From: "IanHollow" <IanHollow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] spotify: preserve the Darwin code signature
Date: Sat, 12 Dec 2026 22:44:57 +0000
Message-ID: <601567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601567
X-GitHub-Login: IanHollow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212224457.0MC6EgRVutcrNxIHUqRIc6302-ihvGX-zi3Pa-rG_ws@z>

Disable stripping for the macOS Spotify package. The bundle passes strict signature verification before fixup, and skipping stripping preserves that signature in the final package.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

## Evidence
```text
https://github.com/NixOS/nixpkgs/pull/575992
Spotify 1.2.98.301 · aarch64-darwin · macOS 27.2.1 · nixpkgs c555305170f8b
Read-only mount / undmg / pre-fixup copy  codesign --verify --deep --strict  exit 0
Stock Nix build and stock fixup replay    codesign --verify --deep --strict  exit 1
Stock fixup with dontStrip                codesign --verify --deep --strict  exit 0
Stock fixup error: code has no resources but signature indicates they must be present
nixpkgs-review rev --package spotify  aarch64-darwin  PASS
Native PR package  codesign --verify --deep --strict  PASS
Native PR package  Authority=Developer ID Application: Spotify
```
| Field | Value |
| --- | --- |
| AI assistance | OpenAI Codex (gpt-6.2-sol), code and validation |
| Human review | Reviewed by the contributor |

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
GitHub: https://github.com/NixOS/nixpkgs/pull/601567
base-commit: a17f07738077750ad5f755481bf804072b56260b
