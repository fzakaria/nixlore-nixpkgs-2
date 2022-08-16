From: "csernazs" <csernazs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Fix pyspnego
Date: Tue, 16 Aug 2022 06:23:45 +0000
Message-ID: <186903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186903
X-GitHub-Login: csernazs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

pyspnego is broken as its `krb5` dependency in the nix expression is specified incorrectly. For example, when it is used by `requests-kerberos` python library, it raises `ImportError` exception.

Example test which shows the issue:
```python
import requests
from pytest_httpserver import HTTPServer
from requests_kerberos import HTTPKerberosAuth


def test_spnego(httpserver: HTTPServer):
    httpserver.expect_request("/auth").respond_with_data(status=401, headers={"WWW-Authenticate": "Negotiate"})
    resp = requests.get(httpserver.url_for("/auth"), auth=HTTPKerberosAuth())

    assert resp.status_code == 401
```
With current nixpkgs master it produces:
```
[...]
        if not HAS_GSSAPI:
>           raise ImportError("GSSAPIProxy requires the Python gssapi library: %s" % GSSAPI_IMP_ERR)
E           ImportError: GSSAPIProxy requires the Python gssapi library: No module named 'krb5'
```
The problem is that `pyspnego` depends on the `pykrb5` python library and not on the `krb5` derivation as specified (which contains the C library, and the related toolchain).

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.11 Release Notes (or backporting 22.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2211-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

CC: @fabaff (pyspnego) @catern (requests-kerberos)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/186903
base-commit: adec518c620a7afe571680b6445d18c9885527bb
