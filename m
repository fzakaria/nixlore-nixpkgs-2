From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] open-policy-agent: 0.32.1 -> 0.33.1
Date: Wed, 06 Oct 2021 15:35:21 +0000
Message-ID: <140769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140769
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Bump open-policy-agent to `0.33.1`

Also enabled the wasm feature and/or the ability to change go tags

Validate wasm works with `./result/bin/opa eval -t wasm 'trace("hello from wasm")`

Added the tests

Times:

* no wasm + no tests (original)
  * `0.53s user 0.12s system 2% cpu 28.378 total`
* wasm + no tests
  * `0.55s user 0.13s system 1% cpu 35.521 total` Δ+7.143s
* no wasm + tests
  * `0.81s user 0.79s system 1% cpu 2:34.90 total` Δ+125.522s
* wasm + tests
  * `0.81s user 0.82s system 0% cpu 3:24.85 total` Δ+176.472s

@nlewo

---

Edit: ok the wasm feature breaks reproducibility. Should we have it off by default?, There might also be concerns with WASM on aarch64 linux and both darwin versions

without wasm eval it's 17 MB, with wasm eval it's 33 MB

Added shell completions too

###### Things done

- Built on platform(s)
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [X] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/#sec-conf-file))
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [X] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/140769
base-commit: 839fb3f5231b29091c6951c0fda29f9b8cd2bc19
