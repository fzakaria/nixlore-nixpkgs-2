From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python310Packages.aiohttp: add missing build inputs: setuptools, wheel
Date: Wed, 25 Jan 2023 12:45:21 +0000
Message-ID: <212602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212602
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Builds of aiohttpd have been failing on powerpc64le since 4553e6237ff3eb7ddb44897d4782d9d1314c4551 with:
```
python3.10-aiohttp>   File "/nix/store/mhw4rs4xb20acvn55iw5i5k5rhaqidnq-python3-3.10.9/lib/python3.10/importlib/__init__.py", line 126, in import_module
python3.10-aiohttp>     return _bootstrap._gcd_import(name[level:], package, level)
python3.10-aiohttp>   File "<frozen importlib._bootstrap>", line 1050, in _gcd_import
python3.10-aiohttp>   File "<frozen importlib._bootstrap>", line 1027, in _find_and_load
python3.10-aiohttp>   File "<frozen importlib._bootstrap>", line 992, in _find_and_load_unlocked
python3.10-aiohttp>   File "<frozen importlib._bootstrap>", line 241, in _call_with_frames_removed
python3.10-aiohttp>   File "<frozen importlib._bootstrap>", line 1050, in _gcd_import
python3.10-aiohttp>   File "<frozen importlib._bootstrap>", line 1027, in _find_and_load
python3.10-aiohttp>   File "<frozen importlib._bootstrap>", line 1004, in _find_and_load_unlocked
python3.10-aiohttp> ModuleNotFoundError: No module named 'setuptools'
python3.10-aiohttp> note: keeping build directory '/nix/tmp/nix-build-python3.10-aiohttp-3.8.3.drv-5'
```
This commit adds `python3Packages.setuptools` as a `propagatedBuildInput`, which many other python packages seem to do. It fixes the build.  I don't know much python, so if there is a better/preferred way to address this please let me know.

###### Things done

- Built on platform(s)
  - [x] powerpc64le-linux
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/212602
base-commit: 637a1f98b5589b41533783a54dcfb8142608d32d
