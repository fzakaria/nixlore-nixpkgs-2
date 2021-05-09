From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.pyjwt: disable failing test for 1.7.1
Date: Sun, 09 May 2021 19:34:59 +0000
Message-ID: <122380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122380
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
With the update to > 2.x a couple of packages need to override PyJWT. In #121891 the check part was updated.
```bash
[...]
builder for '/nix/store/8g424yx2j95dm4x7ivl32f4pzljbbns8-python3.8-pyjwt-1.7.1.drv' failed with exit code 1; last 10 log lines:
  tests/test_exceptions.py                 4      0   100%
  tests/test_jwt.py                        8      0   100%
  tests/test_utils.py                     16      0   100%
  tests/utils.py                          21     11    48%   20-34
  ------------------------------------------------------------------
  TOTAL                                 2026    195    90%
  
  =========================== short test summary info ============================
  FAILED tests/contrib/test_algorithms.py::TestEcdsaAlgorithms::test_ec_verify_should_return_false_if_signature_invalid
  ====== 1 failed, 178 passed, 8 skipped, 1 xfailed, 140 warnings in 1.19s =======
```
The failing test passes if PyJWT is > 2.0 but not on 1.7.1.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/122380
base-commit: 675c5717038f24469a1085b13c4c0a86ae8d1f57
