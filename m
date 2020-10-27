From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openblas: 0.3.10 -> 0.3.12
Date: Tue, 27 Oct 2020 18:01:15 +0000
Message-ID: <101715.c717422337@nixpkgs.nixlore.dev>
In-Reply-To: <101715@nixpkgs.nixlore.dev>
References: <101715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101715#issuecomment-717422337
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't see any breaking changes https://github.com/xianyi/OpenBLAS/releases

However, this seems to break numpy
```
../core/tests/test_multiarray.py::TestDot::test_dot_3args <- ../../nix/store/s68gv9hv4nlmghsraq0qihg76bbiwqjc-python3.8-numpy-1.19.1/lib/python3.8/site-packages/numpy/core/tests/test_multiarray.py Fatal Python error: Segmentation fault
...
  File "/nix/store/s68gv9hv4nlmghsraq0qihg76bbiwqjc-python3.8-numpy-1.19.1/lib/python3.8/site-packages/numpy/_pytesttester.py", line 195 in __call__
  File "<string>", line 1 in <module>
/nix/store/q1zjp9grl4w92qalkdqjs2bj5d0pf8ih-stdenv-linux/setup: line 1303:  3452 Segmentation fault      (core dumped) /nix/store/346skv0d24rqnf4npknbp9h5bs14j8zy-python3-3.8.6/bin/python3.8 -c 'import numpy; numpy.test("fast", verbose=10)'
```
