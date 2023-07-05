From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exiv2: 0.27.6 -> 0.28.0
Date: Wed, 05 Jul 2023 09:15:07 +0000
Message-ID: <231244.c1621354285@nixpkgs.nixlore.dev>
In-Reply-To: <231244@nixpkgs.nixlore.dev>
References: <231244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231244#issuecomment-1621354285
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`github.test_CVE_2018_12265.AdditionOverflowInLoaderExifJpeg` fails on `armv7l-linux`:
```
$ nix-build . --no-out-link --fallback -A pkgs.exiv2 --system armv7l-linux
<............................................................................>
test_run (redmine.test_issue_937.DarwinCoreXmpMetadataPrint) ... ok

======================================================================
FAIL: test_run (github.test_CVE_2018_12265.AdditionOverflowInLoaderExifJpeg)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/build/source/tests/system_tests.py", line 652, in test_run
    self.compare_stderr(i, command, processed_stderr, stderr)
  File "/build/source/tests/system_tests.py", line 773, in compare_stderr
    self._compare_output(
  File "/build/source/tests/system_tests.py", line 745, in _compare_output
    self.assertMultiLineEqual(
AssertionError: 'Erro[319 chars]ata area; ignored.\n' != 'Erro[319 chars]ata area; ignored.\nUncaught exception: Overflow in addition\n'
  Error: Upper boundary of data for directory Image, entry 0x00fe is out of bounds: Offset = 0x0000002a, size = 64, exceeds buffer size by 22 Bytes; truncating the entry
  Warning: Directory Image, entry 0x0201: Strip 0 is outside of the data area; ignored.
  Warning: Directory Image, entry 0x0201: Strip 7 is outside of the data area; ignored.
+ Uncaught exception: Overflow in addition
 : Standard error does not match

----------------------------------------------------------------------
Ran 302 tests in 7.424s

FAILED (failures=1, skipped=10)


80% tests passed, 1 tests failed out of 5

Total Test time (real) =   8.16 sec

The following tests FAILED:
          1 - bugfixTests (Failed)
Errors while running CTest
make: *** [Makefile:71: test] Error 8
```
