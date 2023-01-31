From: "msm-code" <msm-code@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.eth-hash: fix build
Date: Tue, 31 Jan 2023 01:23:52 +0000
Message-ID: <213680.c1409608600@nixpkgs.nixlore.dev>
In-Reply-To: <213680@nixpkgs.nixlore.dev>
References: <213680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213680#issuecomment-1409608600
X-GitHub-Login: msm-code
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Didn't check all build faiulres. One that is particularly obvious:
``` 
[2/15/52 built (4 failed), 852 copied (4484.0/4487.2 MiB), 1042.9 MiB DL] building python3.11-py-ecc-6.0.0 (pytestCheckPhase): tests/test_bn128_and_bls12_381.py::test_pairing_is_non_degenerate[py_ecc.optimized_bn1
error: builder for '/nix/store/5f62bviv86jnvpph2535i1nx3p9lajlz-python3.11-magic-wormhole-mailbox-server-0.4.1.drv' failed with exit code 1;
       last 10 log lines:
       > building
       > Executing setuptoolsBuildPhase
       > Traceback (most recent call last):
       >   File "/build/magic-wormhole-mailbox-server-0.4.1/nix_run_setup", line 8, in <module>
       >     exec(compile(getattr(tokenize, 'open', open)(__file__).read().replace('\\r\\n', '\\n'), __file__, 'exec'))
       >   File "setup.py", line 20, in <module>
       >     long_description=open('README.md', 'rU').read(),
       >                      ^^^^^^^^^^^^^^^^^^^^^^^
       > ValueError: invalid mode: 'rU'
       > /nix/store/chilfhdcsnmwjl7igrw26j1lrc0zar35-stdenv-linux/setup: line 1570: pop_var_context: head of shell_variables not a function context
       For full logs, run 'nix log /nix/store/5f62bviv86jnvpph2535i1nx3p9lajlz-python3.11-magic-wormhole-mailbox-server-0.4.1.drv'.
```
mode `U` is invalid in python 11. Was removed in this commit: https://github.com/magic-wormhole/magic-wormhole-mailbox-server/blob/master/setup.py.

I don't think there is a release with this fix.

Another one is pyramid:
```
error: builder for '/nix/store/fi6vwr8ibyqlk7zd3917skdyy8sjj61l-python3.11-pyramid-2.0.drv' failed with exit code 1;
       last 10 log lines:
       >     return self._domains.get(domain, self).lngettext(singular, plural, num)
       >            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       > AttributeError: 'Translations' object has no attribute 'lngettext'
       >
       > ----------------------------------------------------------------------
       > Ran 2633 tests in 6.423s
       >
       > FAILED (errors=2)
       > Test failed: <unittest.runner.TextTestResult run=2633 errors=2 failures=0>
       > error: Test failed: <unittest.runner.TextTestResult run=2633 errors=2 failures=0>
```
related issue:

https://github.com/Pylons/pyramid/issues/3678
