From: "arcz" <arcz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pythonPackages.crytic-compile: fix missing dependency
Date: Sat, 21 Nov 2020 14:18:33 +0000
Message-ID: <104493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104493
X-GitHub-Login: arcz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
`crytic-compile` uses `setuptools` as a runtime dependency and fails to run without it:
```
$ crytic-compile
Traceback (most recent call last):
  File "/nix/store/2v4m2kxrg39307wy4a0w4sdp0biqy222-python3.8-crytic-compile-0.1.9/bin/.crytic-compile-wrapped", line 6, in <module>
    from crytic_compile.__main__ import main
  File "/nix/store/2v4m2kxrg39307wy4a0w4sdp0biqy222-python3.8-crytic-compile-0.1.9/lib/python3.8/site-packages/crytic_compile/__main__.py", line 10, in <module>
    from pkg_resources import require
ModuleNotFoundError: No module named 'pkg_resources'
```
###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [x] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/104493
base-commit: ecf9cd6a9ad88e75d07488c3588eb8271fa3d2a0
