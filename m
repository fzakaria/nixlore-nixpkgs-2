From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.boa-api: init at 0.1.14
Date: Sat, 24 Dec 2022 01:06:59 +0000
Message-ID: <200072.c1364428971@nixpkgs.nixlore.dev>
In-Reply-To: <200072@nixpkgs.nixlore.dev>
References: <200072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200072#issuecomment-1364428971
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fails to build:
```
util (unittest.loader._FailedTest) ... ERROR
======================================================================
ERROR: util (unittest.loader._FailedTest)
----------------------------------------------------------------------
ImportError: Failed to import test module: util
Traceback (most recent call last):
  File "/nix/store/ar76b3831ydkmfhf0r9v3wbma5i61iz2-python3-3.10.9/lib/python3.10/unittest/loader.py", line 154, in loadTestsFromName
    module = __import__(module_name)
  File "/build/source/boaapi/util.py", line 26, in <module>
    import boaapi.boa_client
  File "/build/source/boaapi/boa_client.py", line 20, in <module>
    from boaapi.util import CookiesTransport, parse_job, fetch_url
ImportError: cannot import name 'CookiesTransport' from partially initialized module 'boaapi.util' (most likely due to a circular import) (/build/source/boaapi/util.py)
----------------------------------------------------------------------
Ran 1 test in 0.000s
FAILED (errors=1)
Test failed: <unittest.runner.TextTestResult run=1 errors=1 failures=0>
```
