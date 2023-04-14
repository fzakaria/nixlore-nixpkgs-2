From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python-cryptography: fix cross
Date: Fri, 14 Apr 2023 06:52:13 +0000
Message-ID: <226120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226120
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR was produced by banging my head against the wall.  Repeatedly.

###### Description of changes

Make `pkgsCross.*.python-cryptography` build.

- setuptools-rust and rustPlatform.cargoSetupHook has been moved  from nativeBuildInputs to buildInputs.

- rustPlatform seems to interfere with splicing, so rustc  and cargo are now top-level parameters in order to facilitate that.

- Two environment variables need to be passed explicitly:

  - CARGO_BUILD_TARGET because otherwise the final link step    attempts to use the hostPlatform linker

  - PYO3_CROSS_LIB_DIR because without it pyo3 throws a fit.

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [x] aarch64-linux (cross from `x86_64-linux`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/226120
base-commit: 5e4d67d2938b5879f2c93d44ca8aff1315243806
