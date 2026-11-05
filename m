From: "kleinbem" <kleinbem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] mesh-llmPlugins.openai-endpoint, mesh-llmPlugins.capsules: init; nixos/mesh-llm: add plugins option
Date: Thu, 05 Nov 2026 10:37:18 +0000
Message-ID: <583565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583565
X-GitHub-Login: kleinbem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261105103718.XIdEuVDK45r0tehqG-ifp9JOuToCko2018S_CpOh7Pw@z>

Add `mesh-llmPlugins.openai-endpoint` (0.2.0) and `mesh-llmPlugins.capsules` (0.1.23), plus `services.mesh-llm.plugins` on NixOS. Upstream downloads prebuilt archives from the [plugin catalog](https://huggingface.co/datasets/meshllm/plugin-catalog) into `~/.mesh-llm` at runtime, which does not work with `DynamicUser` and a read-only system. Building from source lets the module emit `[[plugin]]` entries in `config.toml` and merge matching `settings.plugin` entries by name.

- `openai-endpoint`: connects an OpenAI-compatible server (such as vLLM) to the mesh.
- `capsules`: signed, hash-chained exchange log and an "Evidence" console page.
- Both patch `PROTOC` because their pinned `mesh-llm-plugin` uses a prebuilt `protoc` (upstream: Mesh-LLM/capsules-plugin#310, Mesh-LLM/openai-endpoint-plugin#6).
- Darwin: one `capsules` test is skipped because it needs Apple's `codesign` (not available in the Nix sandbox).
- Both include `updateScript` (`nix-update`) and `meta.changelog`; `mesh-llm` does not rebuild.

Verification:
- `nixpkgs-review` (2 packages, `x86_64-linux` / `aarch64-linux` / `aarch64-darwin`): https://github.com/kleinbem/nixpkgs-review-gha/actions/runs/44912026109
- `mesh-llm.tests.plugins` (3 platforms): offline start test requiring all packaged plugins to reach running: https://github.com/kleinbem/nixpkgs-review-gha/actions/runs/44909203534
- `nixosTests.mesh-llm` VM test with an invite token and `openai-endpoint`: https://github.com/kleinbem/nixpkgs-review-gha/actions/runs/44909206588

Coding was assisted by Antigravity (gemini-2.5-pro) and Claude Code (claude-opus-5-5), with `Assisted-by:` trailers on commits; reviewed, understood, and tested. The PR description is from me.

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
  - [x] [Package tests] at `passthru.tests`.
  - [x] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/583565
base-commit: db9ff8c1a06325c116c1976da367de27ac81d572
