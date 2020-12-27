From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gpy: unbreak on python3.9
Date: Sun, 27 Dec 2020 18:59:46 +0000
Message-ID: <107653.c751503890@nixpkgs.nixlore.dev>
In-Reply-To: <107653@nixpkgs.nixlore.dev>
References: <107653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107653#issuecomment-751503890
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 107653` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python37Packages.gpy
- python37Packages.gpyopt

  7 packages built:

- python37Packages.paramz
- python38Packages.gpy
- python38Packages.gpyopt
- python38Packages.paramz
- python39Packages.gpy
- python39Packages.gpyopt
- python39Packages.paramz

python37Packages.gpy
```
running install tests
...................................F........... /nix/store/c7y36xrsgm31phhi786sshksj47pwll6-python3.7-paramz-0.9.5/lib/python3.7/site-packages/paramz/transformations.py:111: RuntimeWarnin>... /build/GPy-1.9.9/GPy/core/gp.py:87: UserWarning:Your kernel has a different input dimension 1 then the given X dimension 2. Be very sure this is what you want and you have not forgott>............... /build/GPy-1.9.9/GPy/core/gp.py:87: UserWarning:Your kernel has a different input dimension 4 then the given X dimension 5. Be very sure this is what you want and you have>............... /build/GPy-1.9.9/GPy/util/warping_functions.py:142: RuntimeWarning:overflow encountered in cosh
 /build/GPy-1.9.9/GPy/util/warping_functions.py:143: RuntimeWarning:overflow encountered in cosh
 /build/GPy-1.9.9/GPy/util/warping_functions.py:144: RuntimeWarning:overflow encountered in cosh
 /build/GPy-1.9.9/GPy/util/warping_functions.py:152: RuntimeWarning:overflow encountered in cosh
 /build/GPy-1.9.9/GPy/util/warping_functions.py:153: RuntimeWarning:overflow encountered in cosh
...
======================================================================
FAIL: Testing the TP regression with matern32 kernel on 1d data
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/build/GPy-1.9.9/GPy/testing/model_tests.py", line 843, in test_TPRegression_matern32_1D
    self.check_model(matern32, model_type='TPRegression', dimension=1)
  File "/build/GPy-1.9.9/GPy/testing/model_tests.py", line 682, in check_model
    self.assertTrue(m.checkgrad())
AssertionError: False is not true

----------------------------------------------------------------------
Ran 83 tests in 239.213s

FAILED (failures=1)
```
