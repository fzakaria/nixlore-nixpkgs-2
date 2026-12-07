From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] gitMinimal: build without gettext
Date: Mon, 07 Dec 2026 09:01:51 +0000
Message-ID: <598661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598661
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261207090151.W6adOHH2I6fqIPOZOlLoXRcO6Va7RmJf0vJZv2_rDzo@z>

3c6687c88905 (git: streamline gettext usage via withGettext, 2026-10-05) / #569476 added a `withGettext` argument to the `git` package definition.  We want to keep the closure size for `gitMinimal` down, and given it primarily exists for use in unattended settings like `fetchgit`, it doesn't need to have translations of the various user-visible texts.  Save a bit of extra build time and space by disabling gettext for `gitMinimal`.

On aarch64-linux, as reported by `nix path-info -Sh`, this takes gitMinimal from 166.6 MiB to 126.5 MiB.

**Edit**: this now includes two additional changes: stop including `gettext` as a build input if `withGettext` is false, and, more significantly, to stop building `git-gui` and `gitk` as part of the Git builds except when `guiSupport == true`.  That should probably have always been the case, but instead we were just building those executables then deleting them again if `guiSupport` hadn't been set.  That's necessary for this PR because `git-gui` will fail to build if it doesn't have at least one of `tclsh` (which wasn't included if `guiSupport` hadn't been set) or `gettext` (which isn't included as of this PR).

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [x] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/598661
base-commit: 8d8cc58d34eb8679042443241c1d68c019d83c3a
