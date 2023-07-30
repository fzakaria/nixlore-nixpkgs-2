From: "pshirshov" <pshirshov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: numpy
Date: Sun, 30 Jul 2023 17:44:50 +0000
Message-ID: <246225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/246225
X-GitHub-Login: pshirshov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
=================================== FAILURES ===================================
_______________ TestUfunc.test_identityless_reduction_huge_array _______________

self = <numpy.core.tests.test_ufunc.TestUfunc object at 0xcef74100>

    @requires_memory(6 * 1024**3)
    def test_identityless_reduction_huge_array(self):
        # Regression test for gh-20921 (copying identity incorrectly failed)
>       arr = np.zeros((2, 2**31), 'uint8')
E       ValueError: Maximum allowed dimension exceeded

self       = <numpy.core.tests.test_ufunc.TestUfunc object at 0xcef74100>

lib/python3.10/site-packages/numpy/core/tests/test_ufunc.py:1619: ValueError
_________________ TestRemainder.test_float_remainder_overflow __________________

self = <numpy.core.tests.test_umath.TestRemainder object at 0xceb9f490>

    @pytest.mark.skipif(IS_WASM, reason="fp errors don't work in wasm")
    def test_float_remainder_overflow(self):
        a = np.finfo(np.float64).tiny
        with np.errstate(over='ignore', invalid='ignore'):
            div, mod = np.divmod(4, a)
            np.isinf(div)
            assert_(mod == 0)
        with np.errstate(over='raise', invalid='ignore'):
            assert_raises(FloatingPointError, np.divmod, 4, a)
        with np.errstate(invalid='raise', over='ignore'):
>           assert_raises(FloatingPointError, np.divmod, 4, a)

a          = 2.2250738585072014e-308
div        = inf
mod        = 0.0
self       = <numpy.core.tests.test_umath.TestRemainder object at 0xceb9f490>

lib/python3.10/site-packages/numpy/core/tests/test_umath.py:766:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
../qbm69wdh6wylp0qxris5zppghlyg5rvm-python3-3.10.12/lib/python3.10/unittest/case.py:738: in assertRaises
    return context.handle('assertRaises', args, kwargs)
        args       = (<ufunc 'divmod'>, 4, 2.2250738585072014e-308)
        context    = None
        expected_exception = <class 'FloatingPointError'>
        kwargs     = {}
        self       = <numpy.testing._private.utils._Dummy testMethod=nop>
../qbm69wdh6wylp0qxris5zppghlyg5rvm-python3-3.10.12/lib/python3.10/unittest/case.py:200: in handle
    with self:
        args       = [4, 2.2250738585072014e-308]
        callable_obj = <ufunc 'divmod'>
        kwargs     = {}
        name       = 'assertRaises'
        self       = None
../qbm69wdh6wylp0qxris5zppghlyg5rvm-python3-3.10.12/lib/python3.10/unittest/case.py:223: in __exit__
    self._raiseFailure("{} not raised by {}".format(exc_name,
        exc_name   = 'FloatingPointError'
        exc_type   = None
        exc_value  = None
        self       = <unittest.case._AssertRaisesContext object at 0xb5178d78>
        tb         = None
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

self = <unittest.case._AssertRaisesContext object at 0xb5178d78>
standardMsg = 'FloatingPointError not raised by divmod'

    def _raiseFailure(self, standardMsg):
        msg = self.test_case._formatMessage(self.msg, standardMsg)
>       raise self.test_case.failureException(msg)
E       AssertionError: FloatingPointError not raised by divmod

msg        = 'FloatingPointError not raised by divmod'
self       = <unittest.case._AssertRaisesContext object at 0xb5178d78>
standardMsg = 'FloatingPointError not raised by divmod'

../qbm69wdh6wylp0qxris5zppghlyg5rvm-python3-3.10.12/lib/python3.10/unittest/case.py:163: AssertionError
______________________________ TestKind.test_all _______________________________

self = <numpy.f2py.tests.test_kind.TestKind object at 0xcdf1c790>

    def test_all(self):
        selectedrealkind = self.module.selectedrealkind
        selectedintkind = self.module.selectedintkind

        for i in range(40):
>           assert selectedintkind(i) == selected_int_kind(
                i
            ), f"selectedintkind({i}): expected {selected_int_kind(i)!r} but got {selectedintkind(i)!r}"
   Compiling gix-odb v0.50.1
   Compiling gix v0.50.1
E           AssertionError: selectedintkind(19): expected 16 but got -1
E           assert -1 == 16
E            +  where -1 = <fortran function selectedintkind>(19)
E            +  and   16 = selected_int_kind(19)

i          = 19
selectedintkind = <fortran function selectedintkind>
selectedrealkind = <fortran function selectedrealkind>
self       = <numpy.f2py.tests.test_kind.TestKind object at 0xcdf1c790>

lib/python3.10/site-packages/numpy/f2py/tests/test_kind.py:19: AssertionError
=============================== warnings summary ===============================
lib/python3.10/site-packages/numpy/core/tests/test_numeric.py::TestNonarrayArgs::test_dunder_round_edgecases[2147483647--1]
  /nix/store/00mj9m74r1kblrpsy77jz91wcb9bp74i-python3.10-numpy-1.24.2/lib/python3.10/site-packages/numpy/core/tests/test_numeric.py:198: RuntimeWarning: invalid value encountered in cast
    assert_equal(round(val, ndigits), round(np.int32(val), ndigits))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED lib/python3.10/site-packages/numpy/core/tests/test_ufunc.py::TestUfunc::test_identityless_reduction_huge_array - ValueError: Maximum allowed dimension exceeded
FAILED lib/python3.10/site-packages/numpy/core/tests/test_umath.py::TestRemainder::test_float_remainder_overflow - AssertionError: FloatingPointError not raised by divmod
FAILED lib/python3.10/site-packages/numpy/f2py/tests/test_kind.py::TestKind::test_all - AssertionError: selectedintkind(19): expected 16 but got -1
= 3 failed, 26697 passed, 1508 skipped, 1307 deselected, 32 xfailed, 5 xpassed, 1 warning in 220.57s (0:03:40) =
error: builder for '/nix/store/47vmqwg29m7846pbmllfq3v0q7hb30bb-python3.10-numpy-1.24.2.drv' failed with exit code 1;
       last 10 log lines:
       > lib/python3.10/site-packages/numpy/core/tests/test_numeric.py::TestNonarrayArgs::test_dunder_round_edgecases[2147483647--1]
       >   /nix/store/00mj9m74r1kblrpsy77jz91wcb9bp74i-python3.10-numpy-1.24.2/lib/python3.10/site-packages/numpy/core/tests/test_numeric.py:198: RuntimeWarning: invalid value encountered in cast
       >     assert_equal(round(val, ndigits), round(np.int32(val), ndigits))
       >
       > -- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
       > =========================== short test summary info ============================
       > FAILED lib/python3.10/site-packages/numpy/core/tests/test_ufunc.py::TestUfunc::test_identityless_reduction_huge_array - ValueError: Maximum allowed dimension exceeded
       > FAILED lib/python3.10/site-packages/numpy/core/tests/test_umath.py::TestRemainder::test_float_remainder_overflow - AssertionError: FloatingPointError not raised by divmod
       > FAILED lib/python3.10/site-packages/numpy/f2py/tests/test_kind.py::TestKind::test_all - AssertionError: selectedintkind(19): expected 16 but got -1
       > = 3 failed, 26697 passed, 1508 skipped, 1307 deselected, 32 xfailed, 5 xpassed, 1 warning in 220.57s (0:03:40) =
       For full logs, run 'nix log /nix/store/47vmqwg29m7846pbmllfq3v0q7hb30bb-python3.10-numpy-1.24.2.drv'.
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/246225
