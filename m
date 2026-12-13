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
Message-ID: <20261213003316.0RvAQksHRF_IzZQ4aaExz9CHJDi1SdT_vWYW2siD3pQ@z>

In `nixos/tests/gitlab/gitlab.nix`, Alice's and Bob's personal access tokens are created in two separate `gitlab-rails runner` calls. Each call pays a full Rails boot (~38–39s locally, ~58–63s on Hydra).

Create both tokens in one `gitlab-rails runner` call after both users exist, keeping `save!` after each token so failures still abort the test. The root token stays separate because Alice and Bob user creation via the API depends on it.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].

Verified on `x86_64-linux` with `nix build .#nixosTests.gitlab.gitlab --no-link --print-build-logs` (both runs passed):

| Measurement | Before | After |
| --- | ---: | ---: |
| Alice + Bob token creation | 77.15s (38.06s + 39.09s) | 37.48s |
| Test script total | 588.93s | 530.97s |

Direct saving on the token step is 39.67s locally; the rest of the total delta is run-to-run variance.

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests

Assisted-by: OpenCode (Muse Ember 1.1 Free) · patch, VM tests, PR

---
GitHub: https://github.com/NixOS/nixpkgs/pull/601615
base-commit: 31fb9454a28ce04a1617566de6e8ce5acd1816f0
