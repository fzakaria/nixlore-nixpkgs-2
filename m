From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cpython: have powerpc64le use "ppc64le" to follow PEP600
Date: Sun, 10 Apr 2022 01:40:36 +0000
Message-ID: <168083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168083
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

The [PEP600](https://peps.python.org/pep-0600/) standard gives Python's naming scheme for various architectures; it follows the convention which was in use by Fedora in 2014.  According to PEP600, the architecture name for Power PC is `ppc64le`, not `powerpc64le`.  This is also how python3 declares its "supported wheels" under Debian on PowerPC, as checked with `pip debug --verbose`

```
  $ pip debug --verbose | grep powerpc
  $ pip debug --verbose | grep ppc | head
  cp39-cp39-manylinux_2_31_ppc64le
  cp39-cp39-manylinux_2_30_ppc64le
  cp39-cp39-manylinux_2_29_ppc64le
  cp39-cp39-manylinux_2_28_ppc64le
  cp39-cp39-manylinux_2_27_ppc64le
  cp39-cp39-manylinux_2_26_ppc64le
  cp39-cp39-manylinux_2_25_ppc64le
  cp39-cp39-manylinux_2_24_ppc64le
  cp39-cp39-manylinux_2_23_ppc64le
```

Let's adjust the `pythonHostPlatform` expression in cpython/default.nix to pass the architecture using the naming scheme Python expects.

Verified on a Raptor Computing Systems Talos II.

Without this commit, PyQt5 fails to build, failing with "unsupported wheel".  With this commit, it builds successfully.  Currently building qutebrowser for additional verification.

CC: @r-burns @CrystalGamma

###### Things done

Built PyQt5 successfully with this.  Currently building qutebrowser.

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
  - [X] powerpc64le-linux
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/168083
base-commit: 916a137b8fa35a3654a54cd0247f74ba3707a93e
