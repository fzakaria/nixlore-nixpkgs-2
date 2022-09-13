From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildPython*: wrap setuptools in hook for catching conflicts
Date: Tue, 13 Sep 2022 19:27:47 +0000
Message-ID: <185815.c1245863056@nixpkgs.nixlore.dev>
In-Reply-To: <185815@nixpkgs.nixlore.dev>
References: <185815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185815#issuecomment-1245863056
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect claims that 13bb0f49f7afe8296452d70e7782ac1d67b064da `buildPython*: wrap setuptools in hook for catching conflicts` broke `python3Packages.pdm-pep517` in `staging` as:
```
$ nix build -L -f. python3Packages.pdm-pep517
...
python3.10-pdm-pep517> ----------------------------- Captured stderr call -----------------------------
python3.10-pdm-pep517> Traceback (most recent call last):
python3.10-pdm-pep517>   File "/build/pdm-pep517-1.0.4/tests/fixtures/projects/demo-cextension-in-src/setup.py", line 3, in <module>
python3.10-pdm-pep517>     from setuptools import setup
python3.10-pdm-pep517> ModuleNotFoundError: No module named 'setuptools'
python3.10-pdm-pep517> =========================== short test summary info ============================
python3.10-pdm-pep517> FAILED tests/test_api.py::test_build_with_cextension - pdm.pep517.exceptions....
python3.10-pdm-pep517> FAILED tests/test_api.py::test_build_with_cextension_in_src - pdm.pep517.exce...
```
