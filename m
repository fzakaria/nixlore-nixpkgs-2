From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] (attempt to debug libarchive tests on ofborg)
Date: Mon, 02 May 2022 00:11:58 +0000
Message-ID: <171016.c1114375708@nixpkgs.nixlore.dev>
In-Reply-To: <171016@nixpkgs.nixlore.dev>
References: <171016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171016#issuecomment-1114375708
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting, no, that one passes for me:
```
PASS: bsdcat_test
FAIL: bsdcpio_test
PASS: bsdtar_test
PASS: libarchive_test
========================================
   libarchive 3.6.1: ./test-suite.log
========================================

# TOTAL: 4
# PASS:  3
# SKIP:  0
# XFAIL: 0
# FAIL:  1
# XPASS: 0
# ERROR: 0

.. contents:: :depth: 2

FAIL: bsdcpio_test
==================


If tests fail or crash, details will be in:
   /private/tmp/nix-build-libarchive-3.6.1.drv-0/bsdcpio_test.2022-05-01T23.14.25-000

Reference files will be read from: /private/tmp/nix-build-libarchive-3.6.1.drv-0/source/cpio/test
Running tests on: "/private/tmp/nix-build-libarchive-3.6.1.drv-0/source/bsdcpio"
Exercising: bsdcpio 3.6.1 - libarchive 3.6.1 zlib/1.2.12 liblzma/5.2.5 bz2lib/1.0.6 libzstd/1.5.2

  0: test_0                                                          ok
  1: test_basic                                                      ok
  2: test_cmdline                                                    ok
  3: test_extract_cpio_Z                                             ok
  4: test_extract_cpio_bz2                                           ok
  5: test_extract_cpio_grz                                           ok (S)
  6: test_extract_cpio_gz                                            ok
  7: test_extract_cpio_lrz                                           ok (S)
  8: test_extract_cpio_lz                                            ok
  9: test_extract_cpio_lz4                                           ok (S)
 10: test_extract_cpio_lzma                                          ok
 11: test_extract_cpio_lzo                                           ok (S)
 12: test_extract_cpio_xz                                            ok
 13: test_extract_cpio_zstd                                          ok
 14: test_format_newc                                                ok
 15: test_gcpio_compat                                               ok
 16: test_missing_file                                               ok
 17: test_option_0                                                   ok
 18: test_option_B_upper                                             ok
 19: test_option_C_upper                                             ok
 20: test_option_J_upper                                             ok
 21: test_option_L_upper                                             ok
 22: test_option_Z_upper                                             ok
 23: test_option_a                                                   FAIL
 24: test_option_b64encode                                           ok
 25: test_option_c                                                   ok
 26: test_option_d                                                   ok
 27: test_option_f                                                   ok
 28: test_option_grzip                                               ok (S)
 29: test_option_help                                                ok
 30: test_option_l                                                   ok
 31: test_option_lrzip                                               ok (S)
 32: test_option_lz4                                                 ok (S)
 33: test_option_lzma                                                ok
 34: test_option_lzop                                                ok (S)
 35: test_option_m                                                   ok
 36: test_option_passphrase                                          ok
 37: test_option_t                                                   ok
 38: test_option_u                                                   ok
 39: test_option_uuencode                                            ok
 40: test_option_version                                             ok
 41: test_option_xz                                                  ok
 42: test_option_y                                                   ok
 43: test_option_z                                                   ok
 44: test_option_zstd                                                ok
 45: test_owner_parse                                                ok
 46: test_passthrough_dotdot                                         ok
 47: test_passthrough_reverse                                        ok

Totals:
  Tests run:               48
  Tests failed:             1
  Assertions checked:   16365
  Assertions failed:        2
  Skips reported:           8

Failing tests:
  23: test_option_a (2 failures)

Details for failing tests: /private/tmp/nix-build-libarchive-3.6.1.drv-0/bsdcpio_test.2022-05-01T23.14.25-000

FAIL bsdcpio_test (exit status: 1)

============================================================================
Testsuite summary for libarchive 3.6.1
============================================================================
# TOTAL: 4
# PASS:  3
# SKIP:  0
# XFAIL: 0
# FAIL:  1
# XPASS: 0
# ERROR: 0
============================================================================
See ./test-suite.log
Please report to libarchive-discuss@googlegroups.com
============================================================================
```
