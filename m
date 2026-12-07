From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/systemd/state-migrations: init
Date: Mon, 07 Dec 2026 22:23:01 +0000
Message-ID: <598978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598978
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261207222301.HJEL-L7c-yTe5AaHiP353XCNw4V6jvr0n6Z0NOEK0Ok@z>

Adds `systemd.stateMigrations.<name>` to handle service state migrations, inspired by [RFC 155](https://github.com/NixOS/rfcs/pull/155).

Compares the deployed version with the deployed version as stored in a file:

- On fresh install, runs `onFreshInstall`.
- On upgrade, runs `backup`, then `onUpgrade`. `maxSkip` refuses an upgrade that skips a release series.
- On downgrade, `onDowngrade` selects `refuse`, `warn` or `ignore`.

The second commit implements this for Nextcloud, which already ran an upgrade script, but had yet to back up these files beforehand.

A few potential follow-ups are left out, to limit initial scope, like:

- automated recovery from failed upgrades
- downgrades by restoring backups
- version-specific migration approvals
- version-specific upgrade steps

A suggestion at the RFC to [automate rollbacks](https://github.com/NixOS/rfcs/pull/155#issuecomment-1627282102) I have left out of scope.

Assisted-by: Claude:claude-fable-5-2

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
  - [x] [NixOS tests] in [nixos/tests].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/598978
base-commit: 46f5bd8a7e8e19542f6da9b72901e321b877f638
