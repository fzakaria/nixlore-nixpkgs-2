From: "repparw" <repparw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] codex: reuse the latest release tag for nix-update
Date: Sat, 12 Dec 2026 21:33:43 +0000
Message-ID: <601543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601543
X-GitHub-Login: repparw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212213343.c8t22w-hHev0qTj9hYpIJHUVgMM9z3mDpySRoD_t9oM@z>

`update-build-commit.sh` already fetches `/releases/latest` to get `buildCommit`. Letting `nix-update` run GitHub release discovery again fetches the paginated `/releases?per_page=100` list, which exceeds 30 MB on `openai/codex` and repeatedly fails on `r-ryantm` with [HTTP 504](https://nixpkgs-update-logs.nix-community.org/codex/2026-12-05.log) or [incomplete reads](https://nixpkgs-update-logs.nix-community.org/codex/2026-11-25.log).

Validate the `rust-vX.Y.Z` tag from `/releases/latest` and pass its version to `nix-update --version` so release discovery runs once and `buildCommit` and `version` match the same release.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Tested, as applicable:
  - [x] Ran `nix-shell maintainers/scripts/update.nix --argstr package codex --argstr skip-prompt true` on x86_64-linux with `GITHUB_TOKEN`:
    - Unpatched (`1070813e9c51`): failed with HTTP 504 during release discovery.
    - Patched: updated `0.175.0` -> `0.177.3` cleanly (only `version`, `buildCommit`, `src.hash`, and `cargoHash` changed).
  - [x] Confirmed the PR keeps `0.175.0` and evaluates to the same derivation as `master` (Codex itself was not built).

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md

Assisted-by: OpenAI Codex (GPT-6.3-Astra) · diagnosis, patch, verification, PR

---
GitHub: https://github.com/NixOS/nixpkgs/pull/601543
base-commit: 1070813e9c51d0d156d6eb28845db224bfd1b1bc
