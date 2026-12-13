From: "repparw" <repparw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/tests/gitlab: create Alice's and Bob's tokens in one rails runner
Date: Sun, 13 Dec 2026 00:33:16 +0000
Message-ID: <601615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601615
X-GitHub-Login: repparw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Booting Rails dominates personal-access-token creation in this test (the separate Alice and Bob `gitlab-rails runner` invocations each took ~38-39s locally), so creating both tokens repeats that startup. Create both users via the API as before, then create both tokens in a single runner invocation, keeping `save!` after each token so failures still abort the test. The root token remains a separate invocation because creating Alice and Bob via the API depends on it.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests]

Verified on x86_64-linux, before (base) and after (this commit), both runs passed:

```sh
nix build .#nixosTests.gitlab.gitlab --no-link --print-build-logs
```

Timings are the VM test driver's per-command durations (`[Xs]` elapsed markers):

| Measurement | Before | After |
| --- | ---: | ---: |
| Alice + Bob token creation | 77.15s (38.06s + 39.09s, two invocations) | 37.48s (one invocation) |
| Test script total | 588.93s | 530.97s |

Direct saving on the token step: 39.67s. The remaining total-script delta is run-to-run variance in other phases (e.g. the `gitlab.service` wait and `gitlab:check` rake runs were a few seconds faster in the after run). One run each; no aarch64 run was made.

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

Assisted-by: Muse Ember (via OpenCode) · patch, VM tests, PR

---
GitHub: https://github.com/NixOS/nixpkgs/pull/601615
base-commit: 3459edc85ad7c4ef6d99cd2bf2bb88ea56f490d4
