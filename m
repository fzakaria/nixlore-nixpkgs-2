From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pyscf: 1.7.6.post1 -> 2.0.1
Date: Fri, 03 Dec 2021 12:04:53 +0000
Message-ID: <144253.c985465196@nixpkgs.nixlore.dev>
In-Reply-To: <144253@nixpkgs.nixlore.dev>
References: <144253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144253#issuecomment-985465196
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI: building pyscf with MKL leads to the following errors. Note that they fail just above the test's threshold.
```
======================================================================
FAIL: test_c_ragf2 (test_c_agf2.KnownValues)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/build/source/pyscf/agf2/test/test_c_agf2.py", line 45, in test_c_ragf2
    self.assertAlmostEqual(np.max(np.absolute(vv1-vv2)), 0.0, 10)
AssertionError: 2.000888343900442e-10 != 0.0 within 10 places (2.000888343900442e-10 difference)

======================================================================
FAIL: test_c_uagf2 (test_c_agf2.KnownValues)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/build/source/pyscf/agf2/test/test_c_agf2.py", line 66, in test_c_uagf2
    self.assertAlmostEqual(np.max(np.absolute(vv1-vv2)), 0.0, 10)
AssertionError: 2.346496330574155e-10 != 0.0 within 10 places (2.346496330574155e-10 difference)

----------------------------------------------------------------------
Ran 1820 tests in 2344.443s

FAILED (SKIP=4, failures=2)
builder for '/nix/store/07675hcr0ylcm4x7nkjddcrwqba23r7q-python3.9-pyscf-2.0.1.drv' failed with exit code 1
```
