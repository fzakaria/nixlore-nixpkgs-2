From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.green: fix tests
Date: Fri, 17 Sep 2021 11:14:02 +0000
Message-ID: <138221.c921713788@nixpkgs.nixlore.dev>
In-Reply-To: <138221@nixpkgs.nixlore.dev>
References: <138221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138221#issuecomment-921713788
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
Error in green.test.test_integration.TestFinalizer.test_finalizer
  File "/nix/store/dqxic3j7csd4ywn94n4smmnz55p039g3-python3-3.9.6/lib/python3.9/unittest/case.py", line 59, in testPartExecutor
    yield
  File "/nix/store/dqxic3j7csd4ywn94n4smmnz55p039g3-python3-3.9.6/lib/python3.9/unittest/case.py", line 593, in run
    self._callTestMethod(testMethod)
  File "/nix/store/dqxic3j7csd4ywn94n4smmnz55p039g3-python3-3.9.6/lib/python3.9/unittest/case.py", line 550, in _callTestMethod
    method()
  File "/nix/store/jrk1k88kc168qz7sabxwkz3zzmdrq23d-python3.9-green-3.3.0/lib/python3.9/site-packages/green/test/test_integration.py", line 53, in test_finalizer
    output = subprocess.run(
  File "/nix/store/dqxic3j7csd4ywn94n4smmnz55p039g3-python3-3.9.6/lib/python3.9/subprocess.py", line 507, in run
    stdout, stderr = process.communicate(input, timeout=timeout)
  File "/nix/store/dqxic3j7csd4ywn94n4smmnz55p039g3-python3-3.9.6/lib/python3.9/subprocess.py", line 1134, in communicate
    stdout, stderr = self._communicate(input, endtime, timeout)
  File "/nix/store/dqxic3j7csd4ywn94n4smmnz55p039g3-python3-3.9.6/lib/python3.9/subprocess.py", line 1980, in _communicate
    self._check_timeout(endtime, orig_timeout, stdout, stderr)
  File "/nix/store/dqxic3j7csd4ywn94n4smmnz55p039g3-python3-3.9.6/lib/python3.9/subprocess.py", line 1178, in _check_timeout
    raise TimeoutExpired(
subprocess.TimeoutExpired: Command '['/nix/store/jrk1k88kc168qz7sabxwkz3zzmdrq23d-python3.9-green-3.3.0/bin/green', '--finalizer=test_finalizer0.msg', '--maxtasksperchild=1']' timed out after 10 seconds
```

I can reproduce this failure on a machine with high core count (64).
