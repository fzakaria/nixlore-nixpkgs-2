From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: setuptools: sdist reproducibility
Date: Mon, 30 Nov 2020 22:05:14 +0000
Message-ID: <105502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105502
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

The 'sdist' intermediate source derivation of the python setuptools is not currently reproducible.

**To Reproduce**
Steps to reproduce the behavior:
1. `nix-store --query --graph $(nix-instantiate '<nixpkgs>' -A python3Packages.setuptools) | grep sdist`
2. find the derivation path
3. with that derivation path: `nix-build <derivation-path> --check`

**Expected behavior**

'check' should succeed.

We already untar and then retar the generated archive to control the timestamps.

While the version of setuptools we're on (47.3.1) is not very old (June 2020), upstream has since had several releases, up to v50.3.2. A quick test reveals 50.3.2 also does not yet produce stable timestamps. Upstream work on this has started (https://github.com/pypa/setuptools/pull/2136, https://github.com/pypa/setuptools/pull/1512, https://github.com/python/cpython/pull/20331) but stalled.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/105502
