From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] python3Packages.pyftdi: 0.51.2 -> 0.52.0
Date: Wed, 30 Dec 2020 18:10:20 +0000
Message-ID: <107982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107982
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Update to latest upstream release 0.52.0

Disable the tests as they require access to the serial port and fail.
```bash
======================================================================
ERROR: protocol_unix (unittest.loader._FailedTest)
----------------------------------------------------------------------
ImportError: Failed to import test module: protocol_unix
Traceback (most recent call last):
  File "/nix/store/m7080pw0ryjk0jhljp55rq1hd2qy8gki-python3-3.8.6/lib/python3.8/unittest/loader.py", line 154, in loadTestsFromName
    module = __import__(module_name)
  File "/build/source/pyftdi/serialext/protocol_unix.py", line 32, in <module>
    from serial import (SerialBase, SerialException, portNotOpenError,
ImportError: cannot import name 'portNotOpenError' from 'serial' (/nix/store/ivmwqcnbzarm1gh430hwhbwy3bpb34yy-python3.8-pyserial-3.5/lib/python3.8/site-packages/serial/__init__.py)
```
###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/107982
base-commit: 3d2ffa3dbf8782158283a674c6fa03ffff78b019
