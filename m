From: "DrPyser" <DrPyser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python311Packages.python-lsp-server
Date: Fri, 28 Apr 2023 05:20:10 +0000
Message-ID: <228648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/228648
X-GitHub-Login: DrPyser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build `python311Packages.python-lsp-server`

### Build log
```
❯ nix develop
warning: Git tree '/home/drpyser/code/rdf.py' is dirty
error: builder for '/nix/store/m5hv7jvyg3jp21ps1kh6bcql42vvnam1-python3.11-autopep8-2.0.0.drv' failed with exit code 1;
       last 10 log lines:
       > =============================== warnings summary ===============================
       > test/test_autopep8.py::UnitTests::test_detect_encoding
       >   /build/autopep8-2.0.0/autopep8.py:187: DeprecationWarning: lib2to3 package is deprecated and may not be able to parse Python 3.10+
       >     from lib2to3.pgen2 import tokenize as lib2to3_tokenize
       >
       > -- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
       > =========================== short test summary info ============================
       > FAILED test/test_autopep8.py::CommandLineTests::test_in_place_no_modifications_no_writes
       > FAILED test/test_autopep8.py::CommandLineTests::test_in_place_no_modifications_no_writes_with_empty_file
       > ====== 2 failed, 593 passed, 3 skipped, 1 deselected, 1 warning in 31.54s ======
       For full logs, run 'nix log /nix/store/m5hv7jvyg3jp21ps1kh6bcql42vvnam1-python3.11-autopep8-2.0.0.drv'.
error (ignored): error: cannot unlink '/tmp/nix-build-python3-3.11.0.drv-1/Python-3.11.0': Directory not empty
error (ignored): error: cannot unlink '/tmp/nix-build-boost-1.79.0.drv-2/boost_1_79_0/libs': Directory not empty
error: 1 dependencies of derivation '/nix/store/j65s7i8naax7fhira91p80q260l48k06-python3.11-python-lsp-server-1.6.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/4fc8kp0q5dlhyrqbv8c6lilwvn3g5psg-python3-3.11.0-env.drv' failed to build
error: 1 dependencies of derivation '/nix/store/kc1y4mpzsva8klwl6sz91nndf0zzcvlh-nix-shell-env.drv' failed to build
```
### Additional context

Failure occurs when building development shell in a flake for a python project:
https://gist.github.com/DrPyser/8d3ae2d03c9480ccbe03e2461af4afed

### Notify maintainers

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/c86v7bv01y5abwvqaal669hz7n99fcxm-nix-info
copying path '/nix/store/c86v7bv01y5abwvqaal669hz7n99fcxm-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.96, NixOS, 22.11 (Raccoon), 22.11.20230302.96e1871`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `"nixos-21.11.337967.573603b7fdb, nixos-unstable"`
 - channels(drpyser): `"home-manager-21.11, nixos-21.11.337011.e7d63bd0d50, nixos-unstable-22.05pre363562.30d3d79b7d3, nixpkgs-22.05pre363562.30d3d79b7d3"`
 - nixpkgs: `/home/drpyser/.nix-defexpr/channels/nixpkgs
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/228648
