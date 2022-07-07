From: "fogti" <fogti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `jupyterlab_server` test suite fails
Date: Thu, 07 Jul 2022 10:59:01 +0000
Message-ID: <180491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/180491
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. build `python310`'s `jupyterlab_server`
e.g. `pkgs.ytrjupyter` from https://github.com/zseri/nixos-configs/commit/55b3185efa22cf3851e64c23ea6df8cf550ee2dc

### Build log
```
python3.10-jupyterlab_server> tests/test_licenses_api.py::test_licenses_cli[mime_format_parser0-True] PASSED
python3.10-jupyterlab_server> tests/test_licenses_api.py::test_licenses_cli[mime_format_parser0-True] ERROR
python3.10-jupyterlab_server> tests/test_licenses_api.py::test_licenses_cli[mime_format_parser0-False] PASSED
python3.10-jupyterlab_server> tests/test_licenses_api.py::test_licenses_cli[mime_format_parser0-False] ERROR
python3.10-jupyterlab_server> tests/test_licenses_api.py::test_licenses_cli[mime_format_parser1-True] PASSED
python3.10-jupyterlab_server> tests/test_licenses_api.py::test_licenses_cli[mime_format_parser1-True] ERROR
python3.10-jupyterlab_server> tests/test_licenses_api.py::test_licenses_cli[mime_format_parser1-False] PASSED
python3.10-jupyterlab_server> tests/test_licenses_api.py::test_licenses_cli[mime_format_parser1-False] ERROR
python3.10-jupyterlab_server> tests/test_licenses_api.py::test_licenses_cli[mime_format_parser2-True] PASSED
python3.10-jupyterlab_server> tests/test_licenses_api.py::test_licenses_cli[mime_format_parser2-True] ERROR
python3.10-jupyterlab_server> tests/test_licenses_api.py::test_licenses_cli[mime_format_parser2-False] PASSED
python3.10-jupyterlab_server> tests/test_licenses_api.py::test_licenses_cli[mime_format_parser2-False] ERROR
python3.10-jupyterlab_server> tests/test_licenses_api.py::test_labextension_bundle PASSED
python3.10-jupyterlab_server> tests/test_licenses_api.py::test_labextension_bundle ERROR
python3.10-jupyterlab_server> tests/test_listings_api.py::test_get_listing [D 2022-07-07 10:51:14.384 ServerApp](B Config changed: {'NotebookNotary': {'db_file': ':memory:'}}
python3.10-jupyterlab_server> []
```
[full logfile](https://ytrizja.de/misc/e583f2e5e219b074ab6f2576f7526d35e625d2baac9c90cbb77f482d92341876.log) (the file contains ascii escape characters, so reading using `curl https://ytrizja.de/misc/e583f2e5e219b074ab6f2576f7526d35e625d2baac9c90cbb77f482d92341876.log | less` may be advisable)

### Additional context

### Notify maintainers
@costrouc

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.49, NixOS, 22.11 (Raccoon), 22.11.20220706.934a622`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.10.0pre20220706_b0e18df`
 - nixpkgs: `/etc/nix-flake-channels/nixpkgs`
```
(nixpkgs following the `master` branch)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/180491
