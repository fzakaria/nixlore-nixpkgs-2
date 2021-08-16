From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_0/3]_mypy:_0.812_=E2=86=92_0.910?=
Date: Mon, 16 Aug 2021 11:44:49 +0000
Message-ID: <134312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134312
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- types-toml: Init at 0.1.5
- mypy: 0.812 → 0.910

###### Motivation for this change

- types-toml: Init at 0.1.5
  type annotations for `toml`, a new dependency of `mypy`.

- mypy: 0.812 → 0.910
  New versions of `mypy` include significant changes:
  - Switch to [modular `typeshed`](https://mypy-lang.blogspot.com/2021/05/the-upcoming-switch-to-modular-typeshed.html)
  - [`TypeGuard`](https://www.python.org/dev/peps/pep-0647/) support
  - Configuration via `pyproject.toml`

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] ~~Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))~~ N/A
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

###### Issues

@lnl7 @martingms I am having issues getting this to build, as `mypy` apparently
doesn't find the type hints for the `toml` module, even though it should be in
`$PYTHONPATH`.  Any hint (^^') how to proceed?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/134312
base-commit: 7915d1e03f93f3072ab397448830d028202e5d3d
