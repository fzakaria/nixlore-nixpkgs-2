From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-21.05] exiv2: 0.27.3 -> 0.27.4
Date: Sat, 03 Jul 2021 21:02:04 +0000
Message-ID: <128675.c873469738@nixpkgs.nixlore.dev>
In-Reply-To: <128675@nixpkgs.nixlore.dev>
References: <128675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128675#issuecomment-873469738
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

macos 10.15:
```
======================================================================
ERROR: conversions_test (testcases.TestCases)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/private/tmp/nix-build-exiv2-0.27.4.drv-0/source/tests/bash_tests/testcases.py", line 243, in conversions_test
    BT.reportTest('conversions', out)
  File "/private/tmp/nix-build-exiv2-0.27.4.drv-0/source/tests/bash_tests/utils.py", line 565, in reportTest
    raise RuntimeError('\n' + log.to_str())
RuntimeError: 
[INFO] #1 Convert Exif ImageDescription to XMP x-default langAlt value
[INFO] #2 Convert XMP x-default langAlt value back to Exif ImageDescription
[INFO] #3 Convert XMP single non-x-default langAlt value to Exif ImageDescription
[INFO] #4 This shouldn't work: No x-default, more than one language
[INFO] #5 Add a default language to the XMP file and convert to Exif and IPTC
[INFO] #6 Convert an Exif user comment to XMP
[INFO] #7 And back to Exif
[INFO] #8 Convert IPTC keywords to XMP
[INFO] #9 And back to IPTC
[INFO] #10 Convert an Exif tag to an XMP text value
[INFO] #11 And back to Exif
[INFO] #12 Convert an IPTC dataset to an XMP text value
[INFO] #13 And back to IPTC
[INFO] #14 Convert a few other tags of interest from Exif/IPTC to XMP
[INFO] #15 And back to Exif/IPTC
[INFO] #16 https://github.com/Exiv2/exiv2/issues/521
[ERROR] The output of the testcase mismatch the reference
[INFO] The output has been saved to file /private/tmp/nix-build-exiv2-0.27.4.drv-0/source/test/tmp/conversions.out
[INFO] simply_diff:
/private/tmp/nix-build-exiv2-0.27.4.drv-0/source/test/data/conversions.out: 204 lines
/private/tmp/nix-build-exiv2-0.27.4.drv-0/source/test/tmp/conversions.out: 214 lines
The first mismatch is in line 46:
< Xmp.exif.UserComment                         LangAlt     1  lang="x-default" This is a JIS encoded Exif user comment. Or was it?
> Warning: Charset conversion required but no character mapping functionality available.

----------------------------------------------------------------------
Ran 24 tests in 52.815s
```
The "error" seems to consist of a bunch of instances of the message `Warning: Charset conversion required but no character mapping functionality available.` being smattered throughout the output.
