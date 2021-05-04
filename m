From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.astropy: unbreak multiple modules
Date: Tue, 04 May 2021 20:55:54 +0000
Message-ID: <120874.c832239393@nixpkgs.nixlore.dev>
In-Reply-To: <120874@nixpkgs.nixlore.dev>
References: <120874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120874#issuecomment-832239393
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120874` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- python38Packages.glymur
- python38Packages.sunpy
- python39Packages.glymur
- python39Packages.sunpy

  22 packages built:

- python38Packages.aplpy
- python38Packages.asdf
- python38Packages.astropy-healpix
- python38Packages.drms
- python38Packages.pyregion
- python38Packages.pytest-astropy
- python38Packages.pytest-doctestplus
- python38Packages.pytest-filter-subpackage
- python38Packages.radio_beam
- python38Packages.reproject
- python38Packages.spectral-cube
- python39Packages.aplpy
- python39Packages.asdf
- python39Packages.astropy-healpix
- python39Packages.drms
- python39Packages.pyregion
- python39Packages.pytest-astropy
- python39Packages.pytest-doctestplus
- python39Packages.pytest-filter-subpackage
- python39Packages.radio_beam
- python39Packages.reproject
- python39Packages.spectral-cube
```bash
builder for '/nix/store/j2m7r8zkzbbzw4m9dsajmsmbkx5czwn9-python3.8-glymur-0.9.3.drv' failed with exit code 1; last 10 log lines:
  tests/test_jp2k.py: 59 warnings
  tests/test_printing.py: 1 warning
    /build/source/glymur/jp2k.py:1084: DeprecationWarning: `np.int` is a deprecated alias for the builtin `int`. To silence this warning, use `int` by itself. Doing this will not modify any behavior and is safe. When replacing `np.int`, you may wish to use e.g. `np.int64` or `np.int32` to specify the precision. If you wish to review your current use, check the release note link for additional information.
    Deprecated in NumPy 1.20; for more details and guidance: https://numpy.org/devdocs/release/1.20.0-notes.html#deprecations
      rlevel = np.int(np.round(np.log2(step)))
  
  -- Docs: https://docs.pytest.org/en/stable/warnings.html
  =========================== short test summary info ============================
  FAILED tests/test_jp2k.py::TestJp2k::test_thread_support - AssertionError: Fa...
  ======= 1 failed, 450 passed, 1 skipped, 61 warnings in 86.65s (0:01:26) =======
```
