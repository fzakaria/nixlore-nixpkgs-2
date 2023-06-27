From: "luizirber" <luizirber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sourmash: init at 4.8.3
Date: Tue, 27 Jun 2023 00:45:57 +0000
Message-ID: <230596.c1608537072@nixpkgs.nixlore.dev>
In-Reply-To: <230596@nixpkgs.nixlore.dev>
References: <230596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230596#issuecomment-1608537072
X-GitHub-Login: luizirber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm very confused with the current build error... Before it was related to tests, but now it is because a weird mode `130` is being inserted in the [`ffi.dlopen`](https://cffi.readthedocs.io/en/latest/cdef.html#ffi-dlopen-loading-libraries-in-abi-mode), but that doesn't happen by regular Python packaging tooling (nor by running `nix build github:sourmash-bio/sourmash# ; cat result/lib/python3.10/site-packages/sourmash/_lowlevel/__init__.py`, the flake-based package building I have in the upstream repo).
```
$ nix build .#python311Packages.sourmash
error: builder for '/nix/store/ha2j8l482pn0va7wkddb96vasvdmab4a-python3.11-sourmash-4.8.2.drv' failed with exit code 1;
       last 10 log lines:
       >   File "<frozen importlib._bootstrap>", line 1147, in _find_and_load_unlocked
       >   File "<frozen importlib._bootstrap>", line 690, in _load_unlocked
       >   File "<frozen importlib._bootstrap_external>", line 940, in exec_module
       >   File "<frozen importlib._bootstrap>", line 241, in _call_with_frames_removed
       >   File "/nix/store/qgv5ldklwg064vzdal7djzc1wv85f2l2-python3.11-sourmash-4.8.2/lib/python3.11/site-packages/sourmash/__init__.py", line 33, in <module>
       >     from ._lowlevel import ffi, lib
       >   File "/nix/store/qgv5ldklwg064vzdal7djzc1wv85f2l2-python3.11-sourmash-4.8.2/lib/python3.11/site-packages/sourmash/_lowlevel.py", line 7, in <module>
       >     lib = ffi.dlopen(os.path.join(os.path.dirname(__file__), '_lowlevel__lib.so'), 130)
       >           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       > OSError: cannot load library '/nix/store/qgv5ldklwg064vzdal7djzc1wv85f2l2-python3.11-sourmash-4.8.2/lib/python3.11/site-packages/sourmash/_lowlevel__lib.so': invalid mode parameter
       For full logs, run 'nix log /nix/store/ha2j8l482pn0va7wkddb96vasvdmab4a-python3.11-sourmash-4.8.2.drv'.
```
Is anyone aware of a Python hook that could be changing that? Not sure how to fix this...
