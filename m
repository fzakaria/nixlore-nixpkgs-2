From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.Mako: cleanup & enable PyPy tests
Date: Mon, 21 Sep 2020 18:08:01 +0000
Message-ID: <98393.c696279926@nixpkgs.nixlore.dev>
In-Reply-To: <98393@nixpkgs.nixlore.dev>
References: <98393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98393#issuecomment-696279926
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails on pypy2.7, maybe disable?

```
=================================== FAILURES ===================================
____________________ EncodingTest.test_bytestring_passthru _____________________
Traceback (most recent call last):
  File "/build/Mako-1.1.3/test/test_template.py", line 603, in test_bytestring_passthru
    self.assertRaises(UnicodeDecodeError, template.render)
  File "/nix/store/idb40rk8awki0mjjsd2amdj3q1biiwm6-pypy-7.3.1/pypy-c/lib-python/2.7/unittest/case.py", line 473, in assertRaises
    callableObj(*args, **kwargs)
  File "/nix/store/idb40rk8awki0mjjsd2amdj3q1biiwm6-pypy-7.3.1/pypy-c/lib-python/2.7/unittest/case.py", line 116, in __exit__
    "{0} not raised".format(exc_name))
AssertionError: UnicodeDecodeError not raised
=========================== short test summary info ============================
FAILED test/test_template.py::EncodingTest::test_bytestring_passthru - Assert...
======= 1 failed, 406 passed, 59 skipped, 3 deselected in 11.77 seconds ========
builder for '/nix/store/3hvxvax9kf8i24bjs1f8hg1mbzg86760-pypy2.7-Mako-1.1.3.drv' failed with exit code 1
```
