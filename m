From: "antifuchs" <antifuchs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: heisenbridge fails to build: aiohttp at 3.8.0
Date: Sun, 28 Nov 2021 10:03:14 +0000
Message-ID: <147681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147681
X-GitHub-Login: antifuchs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Heisenbridge depends on `aiohttp<3.8,>=3.6`, but as of 15e7302a9a496f061df5abe20bb3f2441f09bad8, nixpkgs ships 3.8.0.

Heisenbridge fixed this in https://github.com/hifi/heisenbridge/commit/cff5d33e0b617e6cf3a44dc00c72b98743175c9e, but there's no release containing that fix yet.

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix build --no-link nixpkgs#heisenbridge` with nixpkgs at https://github.com/NixOS/nixpkgs/commit/15e7302a9a496f061df5abe20bb3f2441f09bad8 or younger
2. :
  ```console
error: builder for '/nix/store/j1z755mdwihqb1krakgkh4id4lfa3688-heisenbridge-1.7.0.drv' failed with exit code 1;
       last 10 log lines:
       > adding 'heisenbridge-1.7.0.dist-info/RECORD'
       > removing build/bdist.linux-x86_64/wheel
       > Finished executing setuptoolsBuildPhase
       > installing
       > Executing pipInstallPhase
       > /build/source/dist /build/source
       > Processing ./heisenbridge-1.7.0-py3-none-any.whl
       > Requirement already satisfied: mautrix<0.12,>=0.10.5 in /nix/store/s8j9i5z0z876ppgg38l64v6rzra1prir-python3.9-mautrix-0.11.3/lib/python3.9/site-packages (from heisenbridge==1.7.0) (0.11.3)
       > ERROR: Could not find a version that satisfies the requirement aiohttp<3.8,>=3.6 (from heisenbridge) (from versions: none)
       > ERROR: No matching distribution found for aiohttp<3.8,>=3.6
```
### Expected behavior

heisenbridge builds.

### Notify maintainers

@sumnerevans

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-darwin"`
 - host os: `Darwin 21.1.0, macOS 10.16`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.4`
 - channels(root): `"nixpkgs-21.03pre262186.e49e3a756b3"`
 - channels(asf): `"darwin, nixpkgs-20.03pre216218.929768261a3"`
 - nixpkgs: `/nix/store/ql3zf52wdclvqj2rg1kjksnzr2k1qqkr-source`
 ```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/147681
