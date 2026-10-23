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
Message-ID: <20261023152759.GMWexEarWlJ8GpwFWcZRnXCHgOF230dYaidCtTjaEfk@z>

Now at 1.0.17, latest stable (https://github.com/block/buzz-app/releases/tag/v1.0.17). The update script skips previews. Relay + NixOS module are in #574877.

Still uses nixpkgs' goose-cli (1.60.2) and buzz-cli (0.5.28) instead of the bundled ones (upstream: block/buzz-app#1781, block/buzz-app#2376). Upstream still pins MeshLLM to 0.79, so the small 0.80.0 patch stays (upstream: block/buzz-app#4209). no-cli-link.patch just regenerated for new context. tauri is 2.13.0 now but builds fine with our cargo-tauri 2.12.6, so the %u workaround stays until NixOS/nixpkgs#596864 lands. Other workarounds still track open upstream stuff: block/buzz-app#1778, block/buzz-app#1779, block/buzz-app#1780, block/buzz-app#1961, block/buzz-app#2089, block/buzz-app#2416, block/buzz-app#2417, block/buzz-app#4210, block/buzz-app#4438, block/buzz-app#4439.

macOS has 13 new test skips (47, was 34). They're new DPoP tests that need a keychain key the build user doesn't have, so they only fail in the sandbox. One new test runs /usr/bin/perl and gets nixpkgs' perl instead of a skip. Linux is still 12.

The update script now passes --use-github-releases, since releases.atom only lists the last 10 releases and a run of previews can push the latest stable out.

Build, tests and installCheck pass on GitHub runners: x86_64-linux and aarch64-linux 2055 passed each, aarch64-darwin all passed. https://github.com/kleinbem/nixpkgs-review-gha/actions/runs/49038349225
nixpkgs-review (1 package built on each): https://github.com/kleinbem/nixpkgs-review-gha/actions/runs/49046377836

Packaging assisted by Claude Code (claude-fable-5-2, claude-opus-5-5), reviewed and tested by me; PR text written by me.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/577918
base-commit: 3459edc85ad7c4ef6d99cd2bf2bb88ea56f490d4
