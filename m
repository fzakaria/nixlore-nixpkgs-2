From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.paperwork-backend: Fix tests
Date: Sun, 21 Aug 2022 13:08:49 +0000
Message-ID: <187707.c1221542937@nixpkgs.nixlore.dev>
In-Reply-To: <187707@nixpkgs.nixlore.dev>
References: <187707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187707#issuecomment-1221542937
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`python310Packages.paperwork-backend` on nixos x86_64:
```
___________________________ TestLibinsane.test_scan ____________________________

self = <tests.docscan.tests_libinsane.TestLibinsane testMethod=test_scan>
args = (), kwds = {'result': <TestCaseFunction test_scan>}

    def __call__(self, *args, **kwds):
>       return self.run(*args, **kwds)

/nix/store/xf1k5k05vg3zn7dfcpfh1qa7ga48hi3m-python3-3.10.6/lib/python3.10/unittest/case.py:650: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
/nix/store/xf1k5k05vg3zn7dfcpfh1qa7ga48hi3m-python3-3.10.6/lib/python3.10/unittest/case.py:575: in run
    self._addSkip(result, self, skip_why)
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

self = <tests.docscan.tests_libinsane.TestLibinsane testMethod=test_scan>
result = <TestCaseFunction test_scan>
test_case = <tests.docscan.tests_libinsane.TestLibinsane testMethod=test_scan>
reason = False

    def _addSkip(self, result, test_case, reason):
        addSkip = getattr(result, 'addSkip', None)
        if addSkip is not None:
>           addSkip(test_case, reason)
E           TypeError: Skipped expected string as 'msg' parameter, got 'bool' instead.
E           Perhaps you meant to use a mark?

/nix/store/xf1k5k05vg3zn7dfcpfh1qa7ga48hi3m-python3-3.10.6/lib/python3.10/unittest/case.py:473: TypeError
```
