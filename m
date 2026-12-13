From: "faukah" <faukah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] os-agent: fix mispelled ldflags, use correct version
Date: Sun, 13 Dec 2026 11:56:20 +0000
Message-ID: <601813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601813
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261213115620.Pd4Y97XDwuoIEKNWXUvkm-0pTOVAl_ZLJknPDQIGAwY@z>

previously:
```
$ /nix/store/35j7xv5wy1i4w2ldxjcmv19cxjdv6mnp-os-agent-1.14.0/bin/os-agent

INFO: 2026/12/13 12:48:30 main.go:36: Start OS-Agent dev
CRITICAL: 2026/12/13 12:48:30 main.go:60: Request to own name refused by policy
```
after commit no. 1:
```
$ /nix/store/xg5nc6iqrc78rcq1a9r0zrp0c803iasw-os-agent-1.14.0/bin/os-agent

INFO: 2026/12/13 12:52:15 main.go:36: Start OS-Agent
CRITICAL: 2026/12/13 12:52:20 main.go:60: Request to own name refused by policy
```
after commit no. 2:
```
$ /nix/store/8h9gnpm2219s4p8ifcbiq58faz5h64yb-os-agent-1.14.0/bin/os-agent

INFO: 2026/12/13 12:53:40 main.go:36: Start OS-Agent 1.14.0
CRITICAL: 2026/12/13 12:53:40 main.go:60: Request to own name refused by policy
```
Signed-off-by: faukah <fau@faukah.com>
Change-Id: I5a9d1d9683aec15748b7be22b0a7d25c6a6a6964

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
GitHub: https://github.com/NixOS/nixpkgs/pull/601813
base-commit: 131e4f23c765f1ca6c5dfe24f5dd747d5a0a9478
