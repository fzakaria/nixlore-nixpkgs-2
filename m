From: "CGenie" <CGenie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix-shell -p haskellPackages.ghcup fails
Date: Thu, 26 Jan 2023 06:07:39 +0000
Message-ID: <212716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/212716
X-GitHub-Login: CGenie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. Run `nix-shell -p haskellPackages.ghcup`

### Build log

At the end of the build I'm getting:
```
==============================
DOCTEST
==============================
src/lib/Haskus/Utils/Variant.hs:669: failure in expression `fromVariant @Double x'
expected: 
          ... error:
          ... `Double' is not a member of '[Int, String, Int]
          ...
 but got: 
          <interactive>:1133:1: error:
              • Double not found in list:
            ^
                 '[Int, String, Int]
              • In the expression: fromVariant @Double x
                In an equation for ‘it’: it = fromVariant @Double x
          
          <interactive>:1133:1: error:
              • `Double' is not a member of '[Int, String, Int]
              • In the expression: fromVariant @Double x
                In an equation for ‘it’: it = fromVariant @Double x
          
          <interactive>:1133:1: error:
              • Double not found in list:
                 '[Int, String, Int]
              • In the expression: fromVariant @Double x
                In an equation for ‘it’: it = fromVariant @Double x

Examples: 228  Tried: 228  Errors: 0  Failures: 1

==============================
SUMMARY
==============================
Test suite tests: FAIL
Test suite logged to: dist/test/haskus-utils-variant-3.3-tests.log
0 of 1 test suites (0 of 1 test cases) passed.
error: builder for '/nix/store/dxfb7skp8jvfhwjha66csvif4gampl23-haskus-utils-variant-3.3.drv' failed with exit code 1
error: 1 dependencies of derivation '/nix/store/3i2gix6gy4cbc0c4adj04lnvbqynvdvv-ghcup-0.1.18.0.drv' failed to build
```
### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/pf0xc9gryi9dyp4c6zmynnp3blc547z9-nix-info
copying path '/nix/store/pf0xc9gryi9dyp4c6zmynnp3blc547z9-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.0-56-generic, Ubuntu, 22.10 (Kinetic Kudu), nobuild`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.12.0`
 - channels(przemek): `"nixpkgs"`
 - nixpkgs: `/home/przemek/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/212716
