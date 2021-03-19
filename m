From: "tyrion" <tyrion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pytest does not build on python310
Date: Fri, 19 Mar 2021 17:36:33 +0000
Message-ID: <116948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/116948
X-GitHub-Login: tyrion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
❯ nix build github:NixOS/nixpkgs/master#legacyPackages.x86_64-linux.python310.pkgs.pytest
builder for '/nix/store/c8a3la4lrsycly2z26sg4pg5azkny4jj-python3.10-pytest-6.1.2.drv' failed with exit code 1; last 10 log lines:
  spec = ModuleSpec(name='pkg_resources.extern.appdirs', loader=<pkg_resources.extern.VendorImporter object at 0x7ffff47d6ee0>)
  
  >   ???
  E   ImportWarning: VendorImporter.exec_module() not found; falling back to load_module()
  
  <frozen importlib._bootstrap>:681: ImportWarning
  =========================== short test summary info ============================
  FAILED testing/test_monkeypatch.py::test_syspath_prepend - ImportWarning: Ven...
  !!!!!!!!!!!!!!!!!!!!!!!!!! stopping after 1 failures !!!!!!!!!!!!!!!!!!!!!!!!!!!
  ============ 1 failed, 403 passed, 2 skipped, 1 deselected in 7.38s ============
```
I tried to fix this, but I was not able. I believe the problem is due to setuptools (see https://github.com/pypa/setuptools/issues/2481 ). So, it might be enough to update setuptools for python 310.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/116948
