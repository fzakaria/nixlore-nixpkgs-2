From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] rspamd: use Lua 5.5 for non-LuaJIT builds
Date: Tue, 06 Oct 2026 18:51:11 +0000
Message-ID: <570975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570975
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261006185111.EmWF1GjmC26uNqWQzqB7rKpSCrvxsC1dslTdc3STBNs@z>

Select Lua 5.5 only when `withLuaJIT = false`. Rspamd 4.3.1 includes explicit [5.5 allocator](https://github.com/rspamd/rspamd/blob/73b8fe1d6b1d154b0fe1d8d90d217b8f036e44a5/src/lua/lua_common.c#L1018) and [GC support](https://github.com/rspamd/rspamd/blob/73b8fe1d6b1d154b0fe1d8d90d217b8f036e44a5/src/lua/lua_common.c#L1182). CMake's first, generic Lua search finds the selected library and headers. The default LuaJIT build is unchanged; custom PUC Lua overrides now use `lua5_5`.

Related to #570322.

Built the non-LuaJIT variant on x86_64-linux and confirmed linkage to Lua 5.5.1. Configuration checks and real daemon mail scans passed for default LuaJIT, baseline non-JIT Lua 5.2 and candidate Lua 5.5. Custom version-checked Lua callbacks produced matching symbols, scores and actions; native utility and hashing modules also loaded. The default package and six default NixOS VM-test derivations are unchanged, so those VM tests were not rerun. Redis/DNS-backed behavior and production load were not tested.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

Implementation assisted by Claude (Opus 5.5); PR description assisted by Codex (GPT-6.1-sol).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/570975
base-commit: 293752d184a9fd3fdf90801b64de96d924d60657
