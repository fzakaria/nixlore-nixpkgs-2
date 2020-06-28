From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] diffoscope: 148 -> 150
Date: Sun, 28 Jun 2020 12:25:59 +0000
Message-ID: <91713.c650745601@nixpkgs.nixlore.dev>
In-Reply-To: <91713@nixpkgs.nixlore.dev>
References: <91713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91713#issuecomment-650745601
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A few more tests are failing for me:
```
diffoscope> result = None, func = <_FuncPtr object at 0x7ffff5ccaa00>
diffoscope> args = (12385872, b'/build/diffoscope-149/tests/data/hello1.wasm')
diffoscope> def errorcheck_null(result, func, args):
diffoscope> if result is None:
diffoscope> err = magic_error(args[0])
diffoscope> >           raise MagicException(err)
diffoscope> E           magic.MagicException: b"Bad magic format `version %#x (MVP)' (bad format char: #)"
diffoscope> /nix/store/cpijcjhlxl95kjsj8iq3xh8jgjl0q6dn-python3.8-python-magic-0.4.18/lib/python3.8/site-packages/magic.py:209: MagicException
diffoscope> =========================== short test summary info ============================
diffoscope> ERROR tests/comparators/test_wasm.py::test_identification - magic.MagicExcept...
diffoscope> ERROR tests/comparators/test_wasm.py::test_no_differences - magic.MagicExcept...
diffoscope> ============ 349 passed, 99 skipped, 2 errors in 103.55s (0:01:43) =============

```
