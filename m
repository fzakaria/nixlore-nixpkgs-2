From: "omasanori" <omasanori@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] sage dependency updates
Date: Sun, 07 Mar 2021 09:01:14 +0000
Message-ID: <114881.r605815086@nixpkgs.nixlore.dev>
In-Reply-To: <114881@nixpkgs.nixlore.dev>
References: <114881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114881#pullrequestreview-605815086
X-GitHub-Login: omasanori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could anyone test the following tests on top of this PR?
```shell
nix-build -E 'with (import ./. {}); sage.tests.override { files = [
  "src/sage/finance/time_series.pyx"
  "src/sage/geometry/polyhedron/library.py"
  "src/sage/geometry/polyhedron/base.py"
  "src/sage/matrix/matrix_double_dense.pyx"
  "src/sage/numerical/sdp.pyx"
  "src/sage/tests/books/computational-mathematics-with-sagemath/float_doctest.py"
]; }'
```
On my test setup some tests fail though they pass on Hydra. I will reinstall the setup next week but I want to get confidence that they are not reproducible failures before doing that.

Some minor nitpicking below.
