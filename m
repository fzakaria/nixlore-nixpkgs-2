From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] criu: Switch to Python 3
Date: Sun, 29 Nov 2020 13:04:16 +0000
Message-ID: <105360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105360
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

I'm currently trying to rid my system of Python 2. I verified that the build still works but unfortunately I cannot test this properly.

`crit --version` or importing `pycriu` in an interactive Python shell fails but that also failed before.
cc @FRidh @jonringer: Any ideas how to package this correctly? It's basically a C program/library that also ships with a Python library (`pycriu` in `lib/python3.8/site-packages/pycriu/`).

I've also tried the following changes:
```
  nativeBuildInputs = [ python3 python3.pkgs.wrapPython ];
  propagatedBuildInputs = with python3.pkgs; [ python protobuf ];
  postFixup = ''
    wrapPythonPrograms # Need something like wrapPythonLibraries
  '';
```
But I'm not getting `$out/nix-support/propagated-build-inputs` and it still fails with:
```console
$ crit --version
Traceback (most recent call last):
  File "/nix/store/dif0rqr5vhspiwyz3i2mlddvrczrn97q-criu-3.15/bin/.crit-wrapped", line 4, in <module>
    from pycriu import cli
  File "/nix/store/dif0rqr5vhspiwyz3i2mlddvrczrn97q-criu-3.15/lib/python3.8/site-packages/pycriu/__init__.py", line 1, in <module>
    from . import rpc_pb2 as rpc
  File "/nix/store/dif0rqr5vhspiwyz3i2mlddvrczrn97q-criu-3.15/lib/python3.8/site-packages/pycriu/rpc_pb2.py", line 5, in <module>
    from google.protobuf.internal import enum_type_wrapper
ModuleNotFoundError: No module named 'google'
```
###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/105360
base-commit: 77816426b69bb754d3f370f22f2a9b211484d227
