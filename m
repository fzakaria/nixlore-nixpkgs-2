From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3.8-pyOpenSSL-20.0.0 (and thus `azure-cli`)fails to build on nixos-unstable-small
Date: Mon, 14 Dec 2020 01:17:35 +0000
Message-ID: <106863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106863
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

Looks like `azure-cli` is broken on `nixos-unstable-small`, due to (at least) pyOpenSSL being broken due to `cryptography`.

Filing this sooner rather than later. I can't look at it at the moment.

cc: @jonringer

**To Reproduce**
```
❯ nix build github:nixos/nixpkgs/nixos-unstable-small#legacyPackages.x86_64-linux.azure-cli
error: --- Error --- nix-daemon
builder for '/nix/store/b711by0zza280whlrsm2hyd65zaxq1ij-python3.8-pyOpenSSL-20.0.0.drv' failed with exit code 1; last 10 log lines:
  adding 'pyOpenSSL-20.0.0.dist-info/top_level.txt'
  adding 'pyOpenSSL-20.0.0.dist-info/RECORD'
  removing build/bdist.linux-x86_64/wheel
  Finished executing setuptoolsBuildPhase
  installing
  Executing pipInstallPhase
  /build/pyOpenSSL-20.0.0/dist /build/pyOpenSSL-20.0.0
  Processing ./pyOpenSSL-20.0.0-py2.py3-none-any.whl
  ERROR: Could not find a version that satisfies the requirement cryptography>=3.2 (from pyopenssl)
  ERROR: No matching distribution found for cryptography>=3.2
error: --- Error ------------------------------------------------------------------------------------------------------------------------------- nix
1 dependencies of derivation '/nix/store/bwy4fnzs95rrr8id8h7zmrb5byzvwv28-python3.8-azure-cli-2.15.1.drv' failed to build
```


`nix log /nix/store/b711by0zza280whlrsm2hyd65zaxq1ij-python3.8-pyOpenSSL-20.0.0.drv`
= https://gist.github.com/colemickens/d68f73d3c2c7dbdc24e776b7cbdb6d51

---
GitHub: https://github.com/NixOS/nixpkgs/issues/106863
