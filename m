From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] arrow-cpp: add cuda support
Date: Sat, 07 May 2022 15:18:45 +0000
Message-ID: <171959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171959
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- arrow-cpp: add cuda support
- python3Packages.pyarrow: add cuda support

###### Description of changes

This PR adds optional cuda support for `arrow-cpp` and
`python3Packages.pyarrow`.

It depends on #171874.

Because the sandbox requires an option `extra-sandbox-paths` set correctly to
run the tests (and a GPU of course) and because a few cuda-unrelated tests appear
to link transitively to libcuda, we can't run any tests that link to libcuda during
build. See https://github.com/NixOS/nix/issues/4489 for details.

I successfully performed some rudimentary operations with `pyarrow` and things appear
to be working:

Fire up `ipython` from a shell:
```
nix-shell -p '((import ./. {}).python3.withPackages(p: with p; [ pyarrow pandas numpy ipython ]))' --run ipython
```
Then, in `ipython`:
```
In [1]: import pyarrow as pa, pyarrow.cuda as cu, pandas as pd, numpy as np

In [2]: df = pd.DataFrame(dict(a=list("aabbc"), b=[1, 2, 3, 4, 5]))

In [3]: t = pa.Table.from_pandas(df)

In [4]: ctx = cu.Context()

In [5]: batch, = t.to_batches()

In [6]: buf = cu.serialize_record_batch(batch, ctx)

In [7]: buf
Out[7]: <pyarrow._cuda.CudaBuffer at 0x7fb1135a8040>

In [8]: buf.to_numba()
Out[8]: <numba.cuda.cudadrv.driver.MemoryPointer at 0x7faff1c95730>

In [9]: num = buf.to_numba()

In [10]: num.context.device
Out[10]: <numba.cuda.cudadrv.devices._DeviceContextManager at 0x7faff1c95640>

In [11]: num.context.device.name
Out[11]: b'NVIDIA GeForce RTX 2080 SUPER'
```
###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [x] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.05 Release Notes (or backporting 21.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2205-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/171959
base-commit: 74c9d7985b2a6457aa7e42a1aa71db3ec3e85cb8
