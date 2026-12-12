From: "kleinbem" <kleinbem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pi-acp: 0.0.35 -> 0.0.36
Date: Sat, 12 Dec 2026 23:46:33 +0000
Message-ID: <601597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601597
X-GitHub-Login: kleinbem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212234633.5NHQ6tSwnCWwkw4oDfwufuh2jvBno7kb8M0l3lQeLfA@z>

https://github.com/svkozak/pi-acp/releases/tag/v0.0.36

r-ryantm couldn't do this one, the agent.ts substitution doesn't match anymore: https://nixpkgs-update-logs.nix-community.org/pi-acp/2026-12-10.log

I dropped that substitution. 0.0.36 gets pi's version through getPiCommand(), and that's already patched to point at nixpkgs' pi.

checkPhase now exports PI_ACP_PI_COMMAND=pi. The new session lifecycle tests empty PATH so `pi --version` fails fast, but with the patched store path every session/new started the real pi (~1.2 s) and 2-4 of them hit the 3 s timeout. It's only set for the check phase, so the installed program isn't affected, and the tests that set it themselves save and restore it.

Needs pi >= 0.99.0, we have pi-coding-agent 1.10.0. No new npm deps.

Tested:
- x86_64-linux: nix-build -A pi-acp, 369/369 tests pass
- ran pi-acp: initialize reports 0.0.36, session/new starts nixpkgs' pi from the store with no pi on PATH and asks for auth (expected, no API key)
- built incl. tests on x86_64-linux, aarch64-linux, aarch64-darwin: https://github.com/kleinbem/nixpkgs-review-gha/actions/runs/49036159888
- nixfmt, nixpkgs-vet, meta.position all clean

Written with assistance from Claude Code (claude-opus-5-5); reviewed, understood, and tested, with `Assisted-by:` trailers on commits.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/601597
base-commit: b2b65c6b96acb5588fabbad157ba2b89c0bf2135
