From: "kleinbem" <kleinbem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] buzz-app: init at 1.0.17
Date: Fri, 23 Oct 2026 15:27:59 +0000
Message-ID: <577918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577918
X-GitHub-Login: kleinbem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261023152759.BhTJ85WKu0qeWlhrb7Sa1gM3QdbpqExybhiDLmDsCcc@z>

Bumped this to 1.0.17, the latest stable release (https://github.com/block/buzz-app/releases/tag/v1.0.17). Previews are skipped by the update script.

The relay and its NixOS module are in a separate PR, #574877.

It still uses nixpkgs' goose-cli (1.60.2) and buzz-cli (0.5.28) in place of the bundled copies (upstream: block/buzz-app#1781, block/buzz-app#2376). MeshLLM is still pinned to 0.79 upstream, so the small patch to 0.80.0 stays (upstream: block/buzz-app#4209). no-cli-link.patch only got regenerated for new context. The tauri crate is 2.13.0 now, but it builds fine with our cargo-tauri 2.12.6, so the %u workaround stays until NixOS/nixpkgs#596864 lands. The rest of the workarounds still track open upstream PRs and issues: block/buzz-app#1778, block/buzz-app#1779, block/buzz-app#1780, block/buzz-app#1961, block/buzz-app#2089, block/buzz-app#2416, block/buzz-app#2417, block/buzz-app#4210, block/buzz-app#4438, block/buzz-app#4439.

On macOS there are 13 new test skips (47 now, was 34): new DPoP tests that want a keychain key the build user doesn't have, which only fails in the Nix sandbox. A new test that runs /usr/bin/perl now gets nixpkgs' perl instead of a skip. Linux still has the same 12.

The update script now passes --use-github-releases: releases.atom only lists the last 10 releases, and a burst of previews can push the latest stable out of it.

Build, tests and installCheck all pass on GitHub runners:
- x86_64-linux + aarch64-linux: 2055 passed each, aarch64-darwin: all passed, https://github.com/kleinbem/nixpkgs-review-gha/actions/runs/49038349225

Packaging assisted by Claude Code (claude-fable-5-2, claude-opus-5-5), reviewed and tested by me; PR text written by me.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/577918
base-commit: 3459edc85ad7c4ef6d99cd2bf2bb88ea56f490d4
