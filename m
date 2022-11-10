From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] gdal: 3.4.2 -> 3.5.2
Date: Thu, 10 Nov 2022 23:10:45 +0000
Message-ID: <179406.c1311026195@nixpkgs.nixlore.dev>
In-Reply-To: <179406@nixpkgs.nixlore.dev>
References: <179406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179406#issuecomment-1311026195
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, and we're still ignoring the tests segfaulting on aarch64-linux

Appears to happen @ 

```
platform linux -- Python 3.10.8, pytest-7.1.3, pluggy-1.0.0 -- /nix/store/z9namwh6673vbzkfbhqdf05ypbp2sil1-python3-3.10.8/bin/python
cachedir: .pytest_cache
rootdir: /build/source/autotest, configfile: pytest.ini
plugins: env-0.6.2
collected 4 items                                                                                                                                                                                                                                                                                                                         

gcore/virtualmem.py::test_virtualmem_1 [New Thread 0x7fcf48f120 (LWP 29586)]

Thread 1 "python" received signal SIGSEGV, Segmentation fault.
0x0000007fd7282c0c in SHORT_copyswap () from /nix/store/pipvvqls04a54fz7wvqwlyy44pfhlw47-python3.10-numpy-1.23.3/lib/python3.10/site-packages/numpy/core/_multiarray_umath.cpython-310-aarch64-linux-gnu.so
```

or, without gdb getting in the way:

```
platform linux -- Python 3.10.8, pytest-7.1.3, pluggy-1.0.0 -- /nix/store/z9namwh6673vbzkfbhqdf05ypbp2sil1-python3-3.10.8/bin/python
cachedir: .pytest_cache
rootdir: /build/source/autotest, configfile: pytest.ini
plugins: env-0.6.2
collected 4 items                                                                                                                                                                                                                                                                                                                         

gcore/virtualmem.py::test_virtualmem_1 PASSED                                                                                                                                                                                                                                                                                       [ 25%]
gcore/virtualmem.py::test_virtualmem_2 Fatal Python error: Segmentation fault

Current thread 0x0000007fb690e020 (most recent call first):
  File "/build/source/autotest/gcore/virtualmem.py", line 111 in test_virtualmem_2
```

https://github.com/OSGeo/gdal/blob/049a667e2c15af7b05cbeaffed873881e6449256/autotest/gcore/virtualmem.py#L111
