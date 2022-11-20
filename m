From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_exempi:_2.5.1_=E2=86=92_2.6.2?=
Date: Sun, 20 Nov 2022 09:01:23 +0000
Message-ID: <201979.c1321074404@nixpkgs.nixlore.dev>
In-Reply-To: <201979@nixpkgs.nixlore.dev>
References: <201979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201979#issuecomment-1321074404
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All failures seem to stem from nix log /nix/store/9nrzsacg0h8p49x9ndh4kwdf5457w850-python3.10-python-xmp-toolkit-2.0.2.drv failure:
```
======================================================================
ERROR: test_can_put_xmp (test.test_files.XMPFilesTestCase)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/build/source/test/test_files.py", line 213, in test_can_put_xmp
    xmpfile.open_file( filename, **kwargs )
  File "/build/source/libxmp/files.py", line 128, in open_file
    _cexempi.files_open( self.xmpfileptr, file_path, open_flags )
  File "/build/source/libxmp/exempi.py", line 459, in files_open
    EXEMPI.xmp_files_open(xfptr, filename.encode('utf-8'), options)
  File "/build/source/libxmp/exempi.py", line 1702, in check_error
    raise XMPError(msg)
libxmp.XMPError: Exempi function failure ("unknown error").

======================================================================
ERROR: test_exempi_bad_combinations (test.test_files.XMPFilesTestCase)
Verify bad combinations of formats and open flags.
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/build/source/test/test_files.py", line 243, in test_exempi_bad_combinations
    xmpfile.open_file( filename, **kwargs )
  File "/build/source/libxmp/files.py", line 128, in open_file
    _cexempi.files_open( self.xmpfileptr, file_path, open_flags )
  File "/build/source/libxmp/exempi.py", line 459, in files_open
    EXEMPI.xmp_files_open(xfptr, filename.encode('utf-8'), options)
  File "/build/source/libxmp/exempi.py", line 1702, in check_error
    raise XMPError(msg)
libxmp.XMPError: Exempi function failure ("unknown error").

======================================================================
ERROR: test_get_xmp (test.test_files.XMPFilesTestCase)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/build/source/test/test_files.py", line 194, in test_get_xmp
    xmpfile = XMPFiles( file_path=filename, **kwargs )
  File "/build/source/libxmp/files.py", line 81, in __init__
    self.open_file( file_path, **kwargs )
  File "/build/source/libxmp/files.py", line 128, in open_file
    _cexempi.files_open( self.xmpfileptr, file_path, open_flags )
  File "/build/source/libxmp/exempi.py", line 459, in files_open
    EXEMPI.xmp_files_open(xfptr, filename.encode('utf-8'), options)
  File "/build/source/libxmp/exempi.py", line 1702, in check_error
    raise XMPError(msg)
libxmp.XMPError: Exempi function failure ("unknown error").

======================================================================
ERROR: test_open_file_with_options (test.test_files.XMPFilesTestCase)
Try all open options
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/build/source/test/test_files.py", line 158, in test_open_file_with_options
    xmpfile.open_file(filename, **kwargs)
  File "/build/source/libxmp/files.py", line 128, in open_file
    _cexempi.files_open( self.xmpfileptr, file_path, open_flags )
  File "/build/source/libxmp/exempi.py", line 459, in files_open
    EXEMPI.xmp_files_open(xfptr, filename.encode('utf-8'), options)
  File "/build/source/libxmp/exempi.py", line 1702, in check_error
    raise XMPError(msg)
libxmp.XMPError: Exempi function failure ("unknown error").

======================================================================
FAIL: test_formats (test.test_exempi.TestExempi)
Verify that check_file_format function works as expected.
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/build/source/test/test_exempi.py", line 440, in test_formats
    self.assertEqual(actual_format, expected_format)
AssertionError: 538976288 != 1195984416

----------------------------------------------------------------------
Ran 76 tests in 0.216s

FAILED (failures=1, errors=4, skipped=3)
Test failed: <unittest.runner.TextTestResult run=76 errors=4 failures=1>
error: Test failed: <unittest.runner.TextTestResult run=76 errors=4 failures=1>
```
