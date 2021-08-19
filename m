From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.pytest-astropy: add empty checkPhase
Date: Thu, 19 Aug 2021 08:28:56 +0000
Message-ID: <134774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134774
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
`pytest-astropy` fails to build. `doCheck = false;` is set but somehow the check phase is running.
```bash
[...]
Executing pythonImportsCheckPhase
pytestcachePhase
pytestCheckPhase
Executing pytestCheckPhase
============================= test session starts ==============================
platform linux -- Python 3.9.6, pytest-6.2.4, py-1.10.0, pluggy-0.13.1
rootdir: /build/pytest-astropy-0.8.0
plugins: hypothesis-6.14.0, astropy-header-0.1.2, doctestplus-0.9.0, filter-subpackage-0.1.1, cov-2.12.1, remotedata-0.3.2, openfiles-0.5.0, arraydiff-0.3
collected 0 items                                                              

============================ no tests ran in 0.01s =============================
builder for '/nix/store/yv6b95hqxw6qwybbn28pxgn3msx2lc8c-python3.9-pytest-astropy-0.8.0.drv' failed with exit code 5
error: build of '/nix/store/yv6b95hqxw6qwybbn28pxgn3msx2lc8c-python3.9-pytest-astropy-0.8.0.drv' failed
```
###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/134774
base-commit: de5b6e117d15a067255109c8be46d4dab181b9a6
