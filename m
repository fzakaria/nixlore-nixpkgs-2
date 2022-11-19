From: "RicArch97" <RicArch97@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python310Packages.junitparser: 1.4.1 -> 2.8.0
Date: Sat, 19 Nov 2022 20:17:36 +0000
Message-ID: <200443.c1320961348@nixpkgs.nixlore.dev>
In-Reply-To: <200443@nixpkgs.nixlore.dev>
References: <200443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200443#issuecomment-1320961348
X-GitHub-Login: RicArch97
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running into the following issue with the tests;
```
ERROR: test_fromstring_numbers_locale_insensitive (tests.test_general.Test_JunitXml)
Case relies on that LC_ALL is set in the console.
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/build/source/tests/test_general.py", line 103, in test_fromstring_numbers_locale_insensitive
    locale.setlocale(locale.LC_NUMERIC, loc)
  File "/nix/store/xcaaly5shfy227ffs8nipxrd49b56iqq-python3-3.10.8/lib/python3.10/locale.py", line 620, in setlocale
    return _setlocale(category, locale)
locale.Error: unsupported locale setting
```
I tried setting `export LC_ALL=en-US.UTF-8` and `export LC_ALL=C.UTF-8` in `checkPhase` but that did not seem to change anything. Any ideas on this?
