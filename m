From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.dask: 2.14.0 -> 2.22.0
Date: Sat, 08 Aug 2020 11:37:51 +0000
Message-ID: <94894.c670918819@nixpkgs.nixlore.dev>
In-Reply-To: <94894@nixpkgs.nixlore.dev>
References: <94894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94894#issuecomment-670918819
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I started a nixpkgs-review and this breaks datatable. Seems like a daunting task to fix everything though so I see no issue merging this already
```
builder for '/nix/store/208ks10wakrcw1n7cxi0z6s0bdphy29w-python3.7-datatable-0.10.1.drv' failed with exit code 4; last 10 log lines:
  ImportError while loading conftest '/build/datatable-0.10.1/tests/conftest.py'.
  tests/__init__.py:13: in <module>
      from datatable.internal import frame_columns_virtual, frame_integrity_check
  /nix/store/q83m72x8qs0wgc21cj05hv481qxr1mbv-python3.7-datatable-0.10.1/lib/python3.7/site-packages/datatable/__init__.py:24: in <module>
      from .frame import Frame
  /nix/store/q83m72x8qs0wgc21cj05hv481qxr1mbv-python3.7-datatable-0.10.1/lib/python3.7/site-packages/datatable/frame.py:23: in <module>
      from datatable.lib._datatable import Frame
  /nix/store/q83m72x8qs0wgc21cj05hv481qxr1mbv-python3.7-datatable-0.10.1/lib/python3.7/site-packages/datatable/lib/__init__.py:31: in <module>
      from . import _datatable as core
  E   ImportError: cannot import name '_datatable' from 'datatable.lib' (/nix/store/q83m72x8qs0wgc21cj05hv481qxr1mbv-python3.7-datatable-0.10.1/lib/python3.7/site-packages/datatable/lib/__init__.py)
error: --- Error --- nix-daemon
1 dependencies of derivation '/nix/store/9z7bc6bqlwmqzlrhxydzc972lvqz65yl-python3.7-xgboost-0.90.drv' failed to build
note: keeping build directory '/tmp/nix-build-python3.8-datatable-0.10.1.drv-0'
error: --- Error --- nix-daemon
builder for '/nix/store/96k410ck2likby2mcpmp5sh6df6q28lk-python3.8-datatable-0.10.1.drv' failed with exit code 4; last 10 log lines:
  ImportError while loading conftest '/build/datatable-0.10.1/tests/conftest.py'.
  tests/__init__.py:13: in <module>
      from datatable.internal import frame_columns_virtual, frame_integrity_check
  /nix/store/j98mxf1r2hakxvvy94sf0hh4kjq78kdv-python3.8-datatable-0.10.1/lib/python3.8/site-packages/datatable/__init__.py:24: in <module>
      from .frame import Frame
  /nix/store/j98mxf1r2hakxvvy94sf0hh4kjq78kdv-python3.8-datatable-0.10.1/lib/python3.8/site-packages/datatable/frame.py:23: in <module>
      from datatable.lib._datatable import Frame
  /nix/store/j98mxf1r2hakxvvy94sf0hh4kjq78kdv-python3.8-datatable-0.10.1/lib/python3.8/site-packages/datatable/lib/__init__.py:31: in <module>
      from . import _datatable as core
  E   ImportError: cannot import name '_datatable' from partially initialized module 'datatable.lib' (most likely due to a circular import) (/nix/store/j98mxf1r2hakxvvy94sf0hh4kjq78kdv-python3.8-datatable-0.10.1/lib/python3.8/site-packages/datatable/lib/__init__.py)
```
