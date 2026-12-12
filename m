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

The updater already fetches `/releases/latest` to resolve `buildCommit`. Asking `nix-update` to discover the release again downloads a release list that can exceed 30 MB. That request has failed with [HTTP 504](https://nixpkgs-update-logs.nix-community.org/codex/2026-12-05.log) and [incomplete reads](https://nixpkgs-update-logs.nix-community.org/codex/2026-11-25.log).

Validate the stable `rust-vX.Y.Z` tag and pass its version to `nix-update` so the version and commit come from the same release.

## Verification

Ran this in separate x86_64-linux checkouts with GitHub authentication.

```sh
nix-shell maintainers/scripts/update.nix --argstr package codex --argstr skip-prompt true
```

- On 1070813e9c51, GitHub returned HTTP 504 during release discovery.
- With the patch, the update from 0.175.0 to 0.177.3 completed. Only the version, commit and source and Cargo hashes changed in the test checkout.
- The PR keeps 0.175.0 and evaluates to the same derivation as master. I did not build Codex.

OpenAI Codex (GPT-6.3-astra) assisted with diagnosis, the patch, verification and this PR description.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/601543
base-commit: 1070813e9c51d0d156d6eb28845db224bfd1b1bc
