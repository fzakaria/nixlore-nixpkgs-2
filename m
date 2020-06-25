From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: haskellPackages.implicit-hie fails to build (test phase)
Date: Thu, 25 Jun 2020 17:21:08 +0000
Message-ID: <91505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91505
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
The haskellPackages.implicit-hie test phase fails.

**To Reproduce**
Steps to reproduce the behavior:

```
nix-repl> :b haskellPackages.implicit-hie
builder for '/nix/store/h08h7ln5ykxfha6rci51yhybm7kpjklf-implicit-hie-0.1.0.0.drv' failed with exit code 1; last 10 log lines:
  
    To rerun use: --match "/Should Succeed/successfully generates cabal hie.yaml for haskell-language-server/"
  
  Randomized with seed 1714634695
  
  Finished in 0.0026 seconds
  14 examples, 3 failures
  Test suite implicit-hie-test: FAIL
  Test suite logged to: dist/test/implicit-hie-0.1.0.0-implicit-hie-test.log
  0 of 1 test suites (0 of 1 test cases) passed.
[0 built (1 failed)]
error: build of '/nix/store/h08h7ln5ykxfha6rci51yhybm7kpjklf-implicit-hie-0.1.0.0.drv' failed
```

Disabling the test phase fixes the issue:
```
nix-repl> :b haskell.lib.dontCheck haskellPackages.implicit-hie

this derivation produced the following outputs:
  doc -> /nix/store/3bm8w9j42314a2k5rb99hwqm85pksrsy-implicit-hie-0.1.0.0-doc
  out -> /nix/store/b5rvbgjs14c35ix68vdwd4sr000mpsaa-implicit-hie-0.1.0.0
```

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.47, NixOS, 20.09pre231796.22a81aa5fc1 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.6`
 - channels(root): `"musnix, nixos-20.09pre231796.22a81aa5fc1, nixos-hardware"`
 - channels(turion): `"home-manager, nixos-19.03-19.03.173691.34c7eb7545d, nixos-unstable-newer-20.09pre231796.22a81aa5fc1, nixpkgs-20.09pre231837.2cd2e7267e5"`
 - nixpkgs: `/home/turion/.nix-defexpr/channels/nixpkgs`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
  - haskellPackages.implicit-hie
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/91505
