From: "asbachb" <asbachb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: patool: build fails due to failing tests
Date: Mon, 02 Aug 2021 23:15:36 +0000
Message-ID: <132476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132476
X-GitHub-Login: asbachb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
```
=========================== short test summary info ============================
FAILED tests/test_mime.py::TestMime::test_mime_file - AssertionError: None !=...
FAILED tests/test_mime.py::TestMime::test_mime_file_xzip - AssertionError: No...
FAILED tests/archives/test_7z.py::Test7z::test_7z_file - patoolib.util.Patool...
FAILED tests/archives/test_pylzma.py::TestPylzma::test_py_lzma_file - patooli...
FAILED tests/archives/test_tar.py::TestTar::test_tar_xz_file - patoolib.util....
FAILED tests/archives/test_xz.py::TestXz::test_xz_file - patoolib.util.Patool...
=========== 6 failed, 68 passed, 96 skipped, 4 deselected in 13.59s ============
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. checkout revision c464dc811ba
2. `nix-build . -A patool`

### Expected behavior
Should build without problems.

### Notify maintainers
@marius851000 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
* patool
* python39Packages.patool
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/132476
